"""Per-page PDF text extraction with OCR fallback.

Pages are opened, processed and released one at a time so memory stays bounded for long
documents. Text is only ever taken from the PDF's text layer or from OCR output; when neither
is reliable, the page is stored with whatever was found (possibly nothing) and flagged for
review. Nothing is ever invented or "corrected".
"""

import logging
import re
import time
from collections.abc import Callable, Iterator
from dataclasses import dataclass, field, replace
from pathlib import Path
from typing import Any

import pypdfium2 as pdfium

from app.core.config import Settings
from app.domain.figures import LayoutLine
from app.domain.page_analysis import Script, detect_script, ordered_question_columns, two_columns
from app.domain.text_quality import (
    ReviewReason,
    assess_text_layer,
    meaningful_char_count,
    normalize_text,
    ocr_languages,
)
from app.integrations.ocr import OcrEngine, OcrFailedError, OcrUnavailableError
from app.models.document import ExtractionMethod
from app.services.page_layout import text_runs

# A horizontal gap wider than this share of the page splits text into separate runs.
COLUMN_GAP = 0.04

logger = logging.getLogger("app.extraction")


def _recover_math_line(source: str, reading: str) -> str | None:
    """Accept OCR operators only when every other character agrees with the PDF line."""
    if "\ufffd" not in source:
        return None
    compact = "".join(reading.split())
    compact = re.sub(r"(?<=\d)[xX](?=\d)", "\u00d7", compact)
    pattern = "".join(
        r"([+\-\u2212\u00d7\u00f7*/=<>])" if char == "\ufffd" else re.escape(char)
        for char in source
        if not char.isspace()
    )
    match = re.fullmatch(pattern, compact)
    if match is None:
        return None
    symbols = iter(match.groups())
    return "".join(next(symbols) if ch == "\ufffd" else ch for ch in source)


def _recover_math_symbols(
    page: pdfium.PdfPage,
    text: str,
    runs: list[LayoutLine],
    width: float,
    height: float,
    language: str,
    ocr: OcrEngine,
    settings: Settings,
) -> str:
    """Read a few damaged equation lines while preserving every other extracted character."""
    if page.get_rotation() != 0 or page.get_bbox()[:2] != (0, 0):
        return text
    candidates = [r for r in runs if "\ufffd" in r.text and re.search(r"\d", r.text)]
    if not candidates or len(candidates) > 12:
        return text
    bitmap = page.render(scale=2)
    image = bitmap.to_pil()
    try:
        for line in candidates:
            source = line.text.strip()
            if not source or text.count(source) != 1:
                continue
            b = line.box
            crop_box = (
                max(0, int(b.left / width * image.width) - 12),
                max(0, int((height - b.top) / height * image.height) - 12),
                min(image.width, int(b.right / width * image.width) + 12),
                min(image.height, int((height - b.bottom) / height * image.height) + 12),
            )
            if crop_box[0] >= crop_box[2] or crop_box[1] >= crop_box[3]:
                continue
            with image.crop(crop_box) as crop:
                try:
                    reading = ocr.recognize(
                        crop,
                        languages=ocr_languages(language),
                        timeout_seconds=settings.ocr_page_timeout_seconds,
                        region=True,
                    )
                except (OcrUnavailableError, OcrFailedError):
                    continue
            if reading.mean_confidence is None or reading.mean_confidence < 65:
                continue
            recovered = _recover_math_line(source, reading.text)
            if recovered:
                text = text.replace(source, recovered, 1)
    finally:
        image.close()
        bitmap.close()
    return text


@dataclass(frozen=True, slots=True)
class PageExtraction:
    page_number: int  # 1-based
    method: ExtractionMethod
    text: str
    ocr_confidence: float | None = None
    review_reasons: tuple[str, ...] = field(default_factory=tuple)
    # Mostly devanagari, latin, both ("mixed"), or too little text to tell ("none").
    script: Script = "none"
    regions: list[dict[str, Any]] = field(default_factory=list)

    @property
    def needs_review(self) -> bool:
        return bool(self.review_reasons)


class ProcessingTimeoutError(RuntimeError):
    """The document's processing budget ran out before all pages were done."""


def extract_pages(
    pdf_path: Path,
    *,
    language: str,
    ocr: OcrEngine,
    settings: Settings,
    start_page: int = 1,
    deadline: float | None = None,
    monotonic: Callable[[], float] = time.monotonic,
) -> Iterator[PageExtraction]:
    """Yield one ``PageExtraction`` per page from ``start_page`` (1-based) to the end.

    Raises ``ProcessingTimeoutError`` (between pages) once ``deadline`` (a
    ``time.monotonic()`` value) has passed.
    """
    document = pdfium.PdfDocument(pdf_path)
    try:
        for index in range(start_page - 1, len(document)):
            if deadline is not None and monotonic() > deadline:
                raise ProcessingTimeoutError
            page = document[index]
            try:
                yield _extract_page(page, index + 1, language=language, ocr=ocr, settings=settings)
            finally:
                page.close()
    finally:
        document.close()


def _extract_page(
    page: pdfium.PdfPage, page_number: int, *, language: str, ocr: OcrEngine, settings: Settings
) -> PageExtraction:
    """The page's text (text layer, else OCR), its script and why it needs review."""
    found = _read_page(page, page_number, language=language, ocr=ocr, settings=settings)
    script = detect_script(found.text)
    extra: list[str] = []
    if language == "en" and script == "devanagari":
        extra.append(ReviewReason.DEVANAGARI_IN_ENGLISH)
    return replace(found, script=script, review_reasons=(*found.review_reasons, *extra))


def _regions(
    lines: list[LayoutLine] | tuple[LayoutLine, ...], width: float, height: float, top: float
) -> list[dict[str, Any]]:
    """Source text runs with boxes in the same top-left fractions as the review screen."""
    regions = []
    for line in lines:
        b = line.box
        if b.width <= 0 or b.height <= 0 or not line.text.strip():
            continue
        coords = [
            b.left / width,
            (top - b.top) / height,
            b.right / width,
            (top - b.bottom) / height,
        ]
        regions.append({"text": line.text, "box": [min(1.0, max(0.0, n)) for n in coords]})
    return regions


def _read_page(
    page: pdfium.PdfPage, page_number: int, *, language: str, ocr: OcrEngine, settings: Settings
) -> PageExtraction:
    text_page = page.get_textpage()
    try:
        layer_text = normalize_text(text_page.get_text_bounded())
        width, height = page.get_size()
        runs = text_runs(text_page, gap=width * COLUMN_GAP)
        columns = two_columns(runs, width)
        if columns and page.get_rotation() == 0:
            ordered = ordered_question_columns(runs, width)
            if ordered:
                layer_text = normalize_text(ordered)
    finally:
        text_page.close()

    verdict = assess_text_layer(
        layer_text,
        language=language,
        min_chars=settings.text_layer_min_chars,
        hindi_min_devanagari_ratio=settings.hindi_min_devanagari_ratio,
    )
    if verdict.acceptable:
        flags: tuple[str, ...] = (ReviewReason.TWO_COLUMNS,) if columns else ()
        if "\ufffd" in layer_text:
            flags += (ReviewReason.REPLACEMENT_CHARACTERS,)
            try:
                layer_text = _recover_math_symbols(
                    page, layer_text, runs, width, height, language, ocr, settings
                )
            except (pdfium.PdfiumError, OSError, ValueError):
                logger.warning("Could not read damaged symbols on page %d", page_number)
        regions = (
            _regions(runs, width, height, height)
            if page.get_rotation() == 0 and page.get_bbox()[:2] == (0, 0)
            else []
        )
        return PageExtraction(
            page_number, ExtractionMethod.TEXT, layer_text, review_reasons=flags, regions=regions
        )

    # The text layer is missing or suspect: try OCR on a rendered image of the page.
    bitmap = page.render(scale=settings.ocr_dpi / 72)
    image = bitmap.to_pil()
    image_width, image_height = image.size
    try:
        result = ocr.recognize(
            image,
            languages=ocr_languages(language),
            timeout_seconds=settings.ocr_page_timeout_seconds,
        )
    except OcrUnavailableError:
        return _fallback(page_number, layer_text, (*verdict.reasons, ReviewReason.OCR_UNAVAILABLE))
    except OcrFailedError:
        logger.warning("OCR failed on page %d", page_number)
        return _fallback(page_number, layer_text, (*verdict.reasons, ReviewReason.OCR_FAILED))
    finally:
        image.close()
        bitmap.close()

    ocr_text = normalize_text(result.text)
    if meaningful_char_count(ocr_text) == 0:
        return _fallback(page_number, layer_text, (*verdict.reasons, ReviewReason.OCR_EMPTY))

    reasons: list[str] = []
    # Scanned pages can be two-column too: the word boxes Tesseract returns are checked with
    # the same rule as text-layer pages (boxes are in the rendered image's pixels).
    if result.lines and two_columns(result.lines, image_width):
        reasons.append(ReviewReason.TWO_COLUMNS)
        ordered = ordered_question_columns(result.lines, image_width)
        if ordered and meaningful_char_count(ordered) == meaningful_char_count(ocr_text):
            ocr_text = normalize_text(ordered)
    if result.mean_confidence is None or result.mean_confidence < settings.ocr_min_confidence:
        reasons.append(ReviewReason.LOW_OCR_CONFIDENCE)
    if meaningful_char_count(ocr_text) < settings.text_layer_min_chars:
        reasons.append(ReviewReason.LITTLE_TEXT)
    return PageExtraction(
        page_number,
        ExtractionMethod.OCR,
        ocr_text,
        ocr_confidence=result.mean_confidence,
        regions=_regions(result.lines, image_width, image_height, 0),
        review_reasons=tuple(reasons),
    )


def _fallback(page_number: int, layer_text: str, reasons: tuple[str, ...]) -> PageExtraction:
    """Keep whatever the text layer had (never invented text) and flag the page."""
    method = ExtractionMethod.TEXT if meaningful_char_count(layer_text) else ExtractionMethod.NONE
    return PageExtraction(page_number, method, layer_text, review_reasons=reasons)


def summarize_methods(methods: set[str]) -> str:
    """Document-level summary of how its pages were extracted."""
    useful = methods - {ExtractionMethod.NONE}
    if not useful:
        return ExtractionMethod.NONE
    if len(useful) == 1:
        return next(iter(useful))
    return "mixed"
