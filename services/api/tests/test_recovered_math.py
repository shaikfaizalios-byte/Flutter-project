from app.services.extraction import _recover_math_line


def test_recover_only_symbols_supported_by_the_same_ocr_line() -> None:
    assert _recover_math_line("784 � 6 � 9 - 30 = 528", "784 ÷ 6 x 9 - 30 = 528") == (
        "784 ÷ 6 \u00d7 9 - 30 = 528"
    )
    assert _recover_math_line("784 � 6 = 528", "784 + 8 = 528") is None
    assert _recover_math_line("784 � 6 = 528", "784 6 = 528") is None


def test_damaged_line_is_cropped_for_ocr_and_original_is_retained_on_failure() -> None:
    import io

    import pypdfium2 as pdfium
    from reportlab.pdfgen import canvas

    from app.core.config import Settings
    from app.domain.figures import Box, LayoutLine
    from app.services.extraction import _recover_math_symbols
    from tests.fakes import FakeOcrEngine

    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer, pagesize=(300, 300))
    pdf.drawString(30, 250, "784 / 6 = 528")
    pdf.save()
    document = pdfium.PdfDocument(buffer.getvalue())
    page = document[0]
    source = "784 � 6 = 528"
    runs = [LayoutLine(source, Box(30, 245, 130, 260))]
    settings = Settings(_env_file=None)
    try:
        ocr = FakeOcrEngine(text="784 ÷ 6 = 528")
        recovered = _recover_math_symbols(page, source, runs, 300, 300, "en", ocr, settings)
        assert recovered == "784 ÷ 6 = 528"
        assert len(ocr.calls) == 1
        assert ocr.calls[0][0][0] < 600
        unavailable = FakeOcrEngine(mode="unavailable")
        assert (
            _recover_math_symbols(page, source, runs, 300, 300, "en", unavailable, settings)
            == source
        )
    finally:
        page.close()
        document.close()
