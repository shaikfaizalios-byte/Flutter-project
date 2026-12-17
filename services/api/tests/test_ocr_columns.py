"""Two-column detection on OCR (scanned) pages: word boxes from Tesseract feed the same
layout rule as text-layer pages, so question order is flagged, never reordered."""

from collections.abc import Sequence
from pathlib import Path

from app.core.config import Settings
from app.domain.figures import Box, LayoutLine
from app.domain.text_quality import ReviewReason
from app.services.extraction import extract_pages
from tests.fakes import FakeOcrEngine
from tests.pdf_factory import image_pdf, text_image


def columns(lines: Sequence[tuple[float, float]]) -> tuple[LayoutLine, ...]:
    return tuple(
        LayoutLine(f"Column text {i}", Box(left, 0, right, 10))
        for i, (left, right) in enumerate(lines)
    )


def test_a_two_column_scanned_page_is_flagged(tmp_path: Path) -> None:
    pdf = tmp_path / "scan.pdf"
    pdf.write_bytes(image_pdf([text_image(["scan"])]))
    # A4 at 300 dpi renders ~2480 px wide: two columns of five lines each.
    two_columns = [*[(100, 1200)] * 5, *[(1300, 2400)] * 5]
    ocr = FakeOcrEngine(text="Column text.\n" * 10, lines=columns(two_columns))

    [page] = list(extract_pages(pdf, language="en", ocr=ocr, settings=Settings()))

    assert page.method == "ocr"
    assert ReviewReason.TWO_COLUMNS in page.review_reasons
    assert page.needs_review


def test_a_one_column_scanned_page_is_not_flagged(tmp_path: Path) -> None:
    pdf = tmp_path / "scan.pdf"
    pdf.write_bytes(image_pdf([text_image(["scan"])]))
    ocr = FakeOcrEngine(text="Full-width text.\n" * 6, lines=columns([(100, 2400)] * 6))

    [page] = list(extract_pages(pdf, language="en", ocr=ocr, settings=Settings()))

    assert page.method == "ocr"
    assert ReviewReason.TWO_COLUMNS not in page.review_reasons
    assert not page.needs_review
