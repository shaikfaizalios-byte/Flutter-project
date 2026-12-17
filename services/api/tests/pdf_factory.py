"""Small synthetic PDFs for tests (generated, so no copyrighted papers are committed)."""

import io
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont
from reportlab.lib import pdfencrypt
from reportlab.lib.utils import ImageReader
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen import canvas

ROOT = Path(__file__).resolve().parents[3]
HINDI_FONT = ROOT / "apps/mobile/assets/fonts/noto_sans_devanagari/NotoSansDevanagari-Regular.ttf"
_HINDI_FONT_NAME = "NotoDevaBench"


def _hindi() -> str:
    """Register the bundled Noto Sans Devanagari once and return its reportlab font name."""
    if _HINDI_FONT_NAME not in pdfmetrics.getRegisteredFontNames():
        pdfmetrics.registerFont(TTFont(_HINDI_FONT_NAME, str(HINDI_FONT)))
    return _HINDI_FONT_NAME

SAMPLE_QUESTION = [
    "Q.1 What is 20% of 150?",
    "(1) 20   (2) 30   (3) 40   (4) 50",
    "Q.2 Choose the synonym of RAPID.",
    "(1) Slow   (2) Quick   (3) Late   (4) Weak",
]


def text_pdf(pages: list[list[str]] | None = None, *, password: str | None = None) -> bytes:
    """A PDF with a real text layer; one inner list of lines per page."""
    pages = pages if pages is not None else [SAMPLE_QUESTION]
    buffer = io.BytesIO()
    encrypt = pdfencrypt.StandardEncryption(password, "owner-secret") if password else None
    pdf = canvas.Canvas(buffer, encrypt=encrypt)
    for lines in pages:
        y = 760
        for line in lines:
            pdf.drawString(72, y, line)
            y -= 20
        pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def text_image(lines: list[str], *, font_path: Path | None = None, size: int = 40) -> Image.Image:
    """Render lines of text into a white image (what a scanned page looks like)."""
    font: ImageFont.FreeTypeFont | ImageFont.ImageFont
    font = ImageFont.truetype(str(font_path), size) if font_path else ImageFont.load_default(size)
    image = Image.new("RGB", (1700, 200 + 80 * len(lines)), "white")
    draw = ImageDraw.Draw(image)
    for i, line in enumerate(lines):
        draw.text((80, 80 + 80 * i), line, fill="black", font=font)
    return image


def image_pdf(images: list[Image.Image]) -> bytes:
    """A 'scanned' PDF: every page is just an image, with no text layer."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    for image in images:
        width, height = 595, 842  # A4 in points
        pdf.drawImage(ImageReader(image), 0, height - 300, width=width, height=300)
        pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def mixed_pdf() -> bytes:
    """Page 1 has a text layer; page 2 is image-only."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    for line in SAMPLE_QUESTION:
        pdf.drawString(72, y, line)
        y -= 20
    pdf.showPage()
    pdf.drawImage(ImageReader(text_image(["Scanned page"])), 0, 542, width=595, height=300)
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def blank_pages_pdf(count: int) -> bytes:
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    for _ in range(count):
        pdf.showPage()
    pdf.save()
    return buffer.getvalue()


PNG_BYTES = (
    b"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00"
    b"\x1f\x15\xc4\x89\x00\x00\x00\rIDATx\x9cc\xf8\x0f\x00\x00\x01\x01\x00\x05\x18\xd8N\x00"
    b"\x00\x00\x00IEND\xaeB`\x82"
)
CORRUPT_PDF = b"%PDF-1.7\n1 0 obj << /Type /Catalog >> endobj\ntrailer garbage\n%%EOF"


def _page_furniture(pdf: canvas.Canvas) -> None:
    """A logo and a footer rule at the same place on every page (decoration)."""
    pdf.circle(560, 760, 15, stroke=1, fill=1)
    pdf.line(36, 30, 576, 30)


def figure_paper_pdf() -> bytes:
    """Two pages of questions with drawn figures (vector paths), for figure detection.

    Q1: four options that are figures; Q2: text only; Q3: a figure in the stem, options on
    one line; Q4: a bar chart with value labels inside it; Q5: a "formula" drawn as graphics
    on the text line; Q6: a question inside a bordered box (layout, not a figure).
    """
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer, pagesize=(612, 792))
    _page_furniture(pdf)
    pdf.drawString(36, 720, "Q.1 Select the Venn diagram that best illustrates the classes.")
    pdf.drawString(36, 700, "(a)")
    pdf.circle(100, 670, 18)
    pdf.circle(120, 670, 18)
    pdf.drawString(36, 630, "(b)")
    for x in (90, 130, 170):
        pdf.circle(x, 600, 14)
    pdf.drawString(36, 560, "(c)")
    pdf.circle(110, 530, 25)
    pdf.circle(110, 530, 15)
    pdf.drawString(36, 490, "(d)")
    pdf.circle(100, 460, 20)
    pdf.drawString(36, 420, "Q.2 What is 20 percent of 150?")
    for i, option in enumerate(["(a) 20", "(b) 30", "(c) 40", "(d) 50"]):
        pdf.drawString(36, 400 - 15 * i, option)
    pdf.drawString(36, 320, "Q.3 How many triangles are there in the following figure?")
    pdf.line(80, 240, 200, 240)
    pdf.line(80, 240, 140, 300)
    pdf.line(200, 240, 140, 300)
    pdf.line(140, 300, 140, 240)
    pdf.drawString(36, 220, "(a) 4 (b) 6 (c) 8 (d) 10")
    pdf.showPage()

    _page_furniture(pdf)
    pdf.drawString(36, 740, "Q.4 The bar graph shows the sales of shops A and B.")
    pdf.rect(60, 600, 200, 120)  # chart frame
    pdf.rect(90, 610, 30, 80, fill=1)
    pdf.rect(170, 610, 30, 50, fill=1)
    pdf.drawString(95, 695, "100")
    pdf.drawString(178, 665, "70")
    pdf.drawString(100, 603, "A")
    pdf.drawString(180, 603, "B")
    pdf.drawString(36, 580, "What is the total sales of both shops?")
    for i, option in enumerate(["(a) 170", "(b) 150", "(c) 130", "(d) 30"]):
        pdf.drawString(36, 560 - 15 * i, option)
    pdf.drawString(36, 480, "Q.5 Find the value of")
    pdf.rect(150, 476, 24, 14)  # a formula drawn as graphics on the text line
    pdf.line(150, 483, 174, 483)
    for i, option in enumerate(["(a) 1", "(b) 2", "(c) 3", "(d) 4"]):
        pdf.drawString(36, 460 - 15 * i, option)
    pdf.rect(30, 290, 400, 100)  # a bordered question
    pdf.drawString(36, 370, "Q.6 Choose the synonym of RAPID.")
    for i, option in enumerate(["(a) Slow", "(b) Quick", "(c) Late", "(d) Weak"]):
        pdf.drawString(36, 350 - 15 * i, option)
    pdf.drawString(36, 200, "Answer Key")
    pdf.drawString(36, 180, "1-(a) 2-(b) 3-(b) 4-(a) 5-(a) 6-(b)")
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def answer_key_table_pdf() -> bytes:
    """Five questions, then an answer key drawn as a grid: a row of question numbers over a
    row of answers, each in its own cell (as coaching and exam PDFs print it)."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    for n in range(1, 6):
        pdf.drawString(72, y, f"Q.{n} Question number {n}?")
        pdf.drawString(72, y - 18, "(a) one   (b) two   (c) three   (d) four")
        y -= 44
    pdf.drawString(72, y, "Answer Key")
    rows = [["Q. No.", "1", "2", "3", "4", "5"], ["Ans.", "b", "c", "a", "d", "b"]]
    top = y - 16
    for r, row in enumerate(rows):
        for c, cell in enumerate(row):
            x = 72 + c * 60
            pdf.rect(x, top - (r + 1) * 22, 60, 22)
            pdf.drawString(x + 8, top - (r + 1) * 22 + 7, cell)
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def two_column_pdf(rows: int = 12) -> bytes:
    """A page set in two columns of questions (like many printed papers)."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)  # US letter, 612 points wide
    y = 760
    for row in range(rows):
        pdf.drawString(50, y, f"Q.{row + 1} Left column question {row + 1}?")
        pdf.drawString(330, y, f"Q.{rows + row + 1} Right column question {row + 1}?")
        y -= 24
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def official_paper_pdf(note: str = "") -> bytes:
    """A paper printed the way papers with official IDs are: a text header per question, the
    question and each option as images, each option labelled by its own ID. Five option questions
    in Physics Section A, then one typed question in Section B."""

    def picture(text: str) -> ImageReader:
        image = Image.new("RGB", (240, 30), "white")
        ImageDraw.Draw(image).text((4, 8), text, fill="black")
        out = io.BytesIO()
        image.save(out, format="PNG")
        out.seek(0)
        return ImageReader(out)

    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer, pagesize=(595, 842))
    y = 800
    pdf.drawString(400, 20, note)  # another version of the paper is another file
    pdf.drawString(40, y, "Physics Section A")
    y -= 24
    for number in range(1, 6):
        if y < 240:
            pdf.showPage()
            y = 800
        pdf.drawString(
            40,
            y,
            f"Question Number : {number} Question Id : {7000000 + number} "
            "Question Type : MCQ Option Shuffling : Yes",
        )
        y -= 40
        pdf.drawImage(picture(f"Question {number}"), 60, y, 240, 30)
        y -= 20
        pdf.drawString(40, y, "Options :")
        for option in range(1, 5):
            y -= 34
            pdf.drawString(40, y, f"{7100000 + number * 10 + option}. ")
            pdf.drawImage(picture(f"Option {option}"), 120, y - 8, 120, 26)
        y -= 34
    pdf.showPage()
    pdf.drawString(40, 800, "Physics Section B")
    pdf.drawString(
        40, 776, "Question Number : 6 Question Id : 7000006 Question Type : SA Display : Yes"
    )
    pdf.drawString(40, 756, "Response Type : Numeric")
    pdf.drawImage(picture("Question 6"), 60, 700, 240, 30)
    pdf.drawString(40, 680, "Possible Answers :")
    pdf.drawString(40, 660, "1")
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


# --- Benchmark fixtures (Phase 12: any exam, any PDF) ------------------------------------------
# Each fixture is synthetic and self-contained so the benchmark runs identically in CI.


def clean_digital_paper_pdf() -> bytes:
    """A clean born-digital MCQ paper: a section heading, five questions with inline options and
    an answer key on one line. The benchmark's "clean" reference case."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    pdf.drawString(72, y, "General Intelligence")
    y -= 26
    for n in range(1, 6):
        pdf.drawString(72, y, f"Q.{n} Question number {n}?")
        pdf.drawString(72, y - 18, "(1) one   (2) two   (3) three   (4) four")
        y -= 44
    pdf.drawString(72, y, "Answer Key")
    pdf.drawString(72, y - 18, "1-(2) 2-(1) 3-(4) 4-(3) 5-(2)")
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def columns_image(left: list[str], right: list[str], *, size: int = 34) -> Image.Image:
    """Two text columns in one image (a scanned two-column page has no text layer)."""
    font = ImageFont.load_default(size)
    image = Image.new("RGB", (1700, 200 + 84 * max(len(left), len(right))), "white")
    draw = ImageDraw.Draw(image)
    for i, line in enumerate(left):
        draw.text((70, 80 + 84 * i), line, fill="black", font=font)
    for i, line in enumerate(right):
        draw.text((880, 80 + 84 * i), line, fill="black", font=font)
    return image


def two_column_scan_pdf() -> bytes:
    """A scanned page with questions in two columns (image only, no text layer)."""
    left = [f"Q.{i + 1} Left scan question {i + 1}?" for i in range(6)]
    right = [f"Q.{i + 7} Right scan question {i + 1}?" for i in range(6)]
    return image_pdf([columns_image(left, right)])


def bilingual_paper_pdf() -> bytes:
    """A born-digital paper with an English question, a Hindi question and one Hindi answer-key
    heading (the bundled Noto Sans Devanagari font keeps the text layer real Unicode)."""
    deva = _hindi()
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    pdf.drawString(72, y, "Q.1 What is 20% of 150?")
    pdf.drawString(72, y - 18, "(1) 20   (2) 30   (3) 40   (4) 50")
    y -= 48
    pdf.setFont(deva, 12)
    pdf.drawString(72, y, "प्रश्न 2. भारत की राजधानी क्या है?")
    pdf.drawString(72, y - 18, "(1) दिल्ली   (2) मुंबई   (3) चेन्नई   (4) कोलकाता")
    y -= 48
    pdf.drawString(72, y, "उत्तर कुंजी")
    y -= 22
    pdf.setFont("Helvetica", 12)
    pdf.drawString(72, y, "1-(2) 2-(1)")
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def section_restart_numbering_pdf() -> bytes:
    """Two sections that each start numbering at Q.1, plus an answer key that only names numbers
    (ambiguous across sections). The key must stay unresolved and out of scoring."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    pdf.drawString(72, y, "Section A")
    y -= 26
    for n in range(1, 3):
        pdf.drawString(72, y, f"Q.{n} Section A question {n}?")
        pdf.drawString(72, y - 18, "(1) a   (2) b   (3) c   (4) d")
        y -= 44
    pdf.drawString(72, y, "Section B")
    y -= 26
    for n in range(1, 3):
        pdf.drawString(72, y, f"Q.{n} Section B question {n}?")
        pdf.drawString(72, y - 18, "(1) a   (2) b   (3) c   (4) d")
        y -= 44
    pdf.drawString(72, y, "Answer Key")
    pdf.drawString(72, y - 18, "1-(2) 2-(1)")
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def math_heavy_scan_pdf() -> bytes:
    """A scanned page whose stem names a value that is a drawn formula (no readable text for it).
    The benchmark's fake OCR returns the text, including Mathematical Alphanumeric symbols."""
    return image_pdf([text_image(["Q.1 Find the value of the expression below.",
                                 "(1) 4 (2) 6 (3) 8 (4) 10"])])


def descriptive_paper_pdf() -> bytes:
    """A paper of written questions with model answers (Q&A-notes layout, no options)."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    for n in range(1, 4):
        pdf.drawString(72, y, f"Q.{n} Explain in your own words point number {n}.")
        pdf.drawString(72, y - 18, "Answer:")
        pdf.drawString(72, y - 36, f"The model answer for point {n} is written here.")
        y -= 64
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def textbook_chapter_pdf() -> bytes:
    """A textbook chapter in one file: explanatory prose, a worked example, an exercise block of
    MCQs and an answer table — the mixed-content case."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    for line in [
        "Chapter 3: Percentages",
        "A percentage expresses a number as a fraction of one hundred. It is",
        "useful for comparing changes over time and for pricing questions.",
        "Example 1. A price rises by 20% and then falls by 10%.",
        "Solution: successive change = 20 - 10 - (20 x 10)/100 = 8% net rise.",
        "Exercise 1",
        "Q.1 A price rises by 20% and then falls by 10%. Net change?",
        "(1) 8% rise   (2) 10% rise   (3) 8% fall   (4) 10% fall",
        "Q.2 30% of 200 is",
        "(1) 40   (2) 60   (3) 70   (4) 90",
        "Answers",
        "1-(1) 2-(2)",
    ]:
        pdf.drawString(72, y, line)
        y -= 20
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def lecture_notes_pdf() -> bytes:
    """Lecture notes with no questions at all (prose and bullets)."""
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer)
    y = 760
    for line in [
        "Linear equations — lecture notes",
        "A linear equation is an equation of the first degree.",
        "• The slope of y = mx + c is m.",
        "• Two lines are parallel when their slopes are equal.",
        "• Practice: rewrite word problems as equations first.",
    ]:
        pdf.drawString(72, y, line)
        y -= 22
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()
