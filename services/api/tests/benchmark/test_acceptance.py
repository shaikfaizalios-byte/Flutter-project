"""Phase 12 benchmark acceptance cases (the brief's section 5), run against real Postgres.

The cases cover custom exams, standalone study, repeated methods, ambiguous keys, and partial
extraction. Fixture measurements are recorded in docs/global/phase-12-plan.md.
"""

import uuid
from typing import Any, cast

from fastapi import FastAPI
from fastapi.testclient import TestClient
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.domain.segmentation import IssueCode, PageText, segment
from app.integrations.storage import LocalDocumentStorage
from tests.fakes import FakeOcrEngine
from tests.pdf_factory import (
    bilingual_paper_pdf,
    mixed_pdf,
    section_restart_numbering_pdf,
    text_pdf,
)

URL = "/api/v1/documents"


def upload_exam(
    client: TestClient, content: bytes, exam_code: str, language: str = "en"
) -> uuid.UUID:
    response = client.post(
        URL,
        files={"file": ("p.pdf", content, "application/pdf")},
        data={"exam_code": exam_code, "language": language},
    )
    assert response.status_code == 201, response.text
    return uuid.UUID(response.json()["id"])


def questions_of(client: TestClient, document_id: uuid.UUID) -> list[dict[str, Any]]:
    response = client.get("/api/v1/questions", params={"document_id": str(document_id)})
    assert response.status_code == 200, response.text
    return cast(list[dict[str, Any]], response.json()["items"])


def repeats(client: TestClient, exam_code: str) -> dict[str, Any]:
    response = client.get("/api/v1/insights/repeats", params={"exam": exam_code})
    assert response.status_code == 200, response.text
    return cast(dict[str, Any], response.json())


# --- A1: custom exam end to end --------------------------------------------------------------


def test_a_learner_creates_an_unknown_exam_imports_two_papers_and_practises_a_model(
    db_client: TestClient, db_session: Session, storage: LocalDocumentStorage, settings: Settings
) -> None:
    created = db_client.post(
        "/api/v1/me/exams",
        json={
            "name": "My Aptitude Test",
            "kind": "mcq",
            "options_per_question": 4,
            "languages": ["en"],
            "conducting_body": "Self",
        },
    )
    assert created.status_code == 201, created.text
    exam_code = created.json()["code"]
    assert exam_code.startswith("MY_")

    topic = db_client.post(
        "/api/v1/topics",
        json={
            "exam_code": exam_code,
            "subject": "Quant",
            "name": "Percentages",
            "keywords": ["successive", "change"],
        },
    )
    assert topic.status_code == 201, topic.text
    topic_id = topic.json()["id"]

    # Two papers with the same successive-change method, worded differently.
    paper_a = upload_exam(
        db_client,
        text_pdf(
            [
                [
                    "Q.1 A price rises by 20% and then falls by 10%. Find the net change.",
                    "(1) 8% rise (2) 10% rise (3) 8% fall (4) 10% fall",
                    "Answer Key",
                    "1-(1)",
                ]
            ]
        ),
        exam_code,
    )
    paper_b = upload_exam(
        db_client,
        text_pdf(
            [
                [
                    "Q.1 A population falls by 5% and then rises by 12%. Find the net change.",
                    "(1) 6.4% rise (2) 7% fall (3) 6.4% fall (4) 7% rise",
                    "Answer Key",
                    "1-(1)",
                ]
            ]
        ),
        exam_code,
    )
    for _ in (paper_a, paper_b):
        from tests.test_document_processing import run_worker

        run_worker(db_session, storage, settings, FakeOcrEngine())

    # A named model under the topic (created before review so one pass can set it).
    pattern = db_client.post(
        "/api/v1/patterns",
        json={"topic_id": topic_id, "name": "Successive change", "keywords": ["rise", "fall"]},
    )
    assert pattern.status_code == 201, pattern.text
    pattern_id = pattern.json()["id"]

    # Review: put every question on the topic and the model.
    for document_id in (paper_a, paper_b):
        for q in questions_of(db_client, document_id):
            patched = db_client.patch(
                f"/api/v1/questions/{q['id']}",
                json={"topic_id": topic_id, "pattern_id": pattern_id},
            )
            assert patched.status_code == 200, patched.text
    # Verify last: any content edit un-verifies a question, so verification comes after edits.
    for document_id in (paper_a, paper_b):
        for q in questions_of(db_client, document_id):
            verified = db_client.patch(
                f"/api/v1/questions/{q['id']}", json={"verification_status": "verified"}
            )
            assert verified.status_code == 200, verified.text
            read = db_client.get(f"/api/v1/questions/{q['id']}").json()
            assert read["verification_status"] == "verified", read

    report = repeats(db_client, exam_code)
    by_name = {t["name"]: t for t in report["topics"]}
    assert by_name["Percentages"]["confirmed"]["questions"] == 2
    assert by_name["Percentages"]["confirmed"]["papers"] == 2

    # The two wordings are one wording-based group.
    assert report["similar_groups"], "expected a worded-alike group across the two papers"
    group = report["similar_groups"][0]
    assert group["papers"] == 2
    assert group["evidence"] == "successive_percent"
    a, b = (q["question_id"] for q in group["questions"])
    pair_url = f"/api/v1/insights/repeats/pairs/{a}/{b}"
    assert db_client.put(pair_url, json={"same_method": True}).status_code == 204
    assert repeats(db_client, exam_code)["similar_groups"][0]["questions"][1]["reviewed_with_first"]
    assert db_client.put(pair_url, json={"same_method": False}).status_code == 204
    assert repeats(db_client, exam_code)["similar_groups"] == []

    # Practise by the named model.
    started = db_client.post(
        "/api/v1/practice/sessions", json={"exam_code": exam_code, "pattern_id": pattern_id}
    )
    assert started.status_code == 201, started.text
    assert started.json()["items"]  # at least one question of the model is practisable

    already_presented = [item["question_id"] for item in started.json()["items"]]
    again = db_client.post(
        "/api/v1/practice/sessions", json={"fresh_variant_ids": already_presented, "count": 1}
    )
    assert again.json()["error"]["code"] == "no_questions_available"


# --- A2: study a PDF with no exam (increment 1) ----------------------------------------------


def test_a_learner_uploads_without_choosing_an_exam(
    db_client: TestClient, db_session: Session, storage: LocalDocumentStorage, settings: Settings
) -> None:
    from tests.pdf_factory import lecture_notes_pdf

    response = db_client.post(
        URL,
        files={"file": ("notes.pdf", lecture_notes_pdf(), "application/pdf")},
        data={"language": "en"},
    )
    assert response.status_code == 201, response.text
    document_id = uuid.UUID(response.json()["id"])
    from tests.test_document_processing import run_worker

    run_worker(db_session, storage, settings, FakeOcrEngine())
    read = db_client.get(f"{URL}/{document_id}").json()
    assert read["exam_code"] is None
    # The prose stays readable/searchable even when it holds no questions.
    pages = db_client.get(f"{URL}/{document_id}/pages").json()["items"]
    assert pages and any("slope" in str(p["text"]) for p in pages)
    assert read["questions_found"] == 0
    assert db_client.get(f"{URL}/{document_id}/matching-pages", params={"q": "SLOPE"}).json() == [
        p["page_number"] for p in pages if "slope" in p["text"].lower()
    ]
    assert db_client.get(f"{URL}/{document_id}/matching-pages", params={"q": "%_"}).json() == []
    source = next(r for r in pages[0]["regions"] if "slope" in r["text"])
    assert 0 <= source["box"][0] < source["box"][2] <= 1
    assert 0 <= source["box"][1] < source["box"][3] <= 1
    assert (
        db_client.put(f"{URL}/{document_id}/details", json={"collection": "Algebra"}).json()[
            "collection"
        ]
        == "Algebra"
    )
    assert (
        db_client.get(f"{URL}/{document_id}/pages/1/image").headers["content-type"] == "image/png"
    )
    cast(FastAPI, db_client.app).state.ocr_engine = FakeOcrEngine(text="The slope is m")
    region = db_client.post(f"{URL}/{document_id}/pages/1/ocr", json={"box": [0.1, 0.1, 0.9, 0.3]})
    assert region.json()["text"] == "The slope is m", region.text
    assert db_client.get(f"{URL}/{document_id}/pages").json()["items"] == pages


# --- A3: bilingual paper + duplicate sitting do not inflate counts ---------------------------


def test_a_bilingual_paper_and_a_duplicate_upload_do_not_inflate_sitting_counts(
    db_client: TestClient, db_session: Session, storage: LocalDocumentStorage, settings: Settings
) -> None:
    created = db_client.post(
        "/api/v1/me/exams",
        json={
            "name": "Session Exam",
            "kind": "mcq",
            "options_per_question": 4,
            "languages": ["en", "hi"],
            "counting_unit": "session",
        },
    )
    assert created.status_code == 201, created.text
    exam_code = created.json()["code"]
    topic = db_client.post(
        "/api/v1/topics",
        json={"exam_code": exam_code, "subject": "General", "name": "GK", "keywords": []},
    )
    topic_id = topic.json()["id"]

    first = upload_exam(db_client, bilingual_paper_pdf(), exam_code, language="hi")
    # The same sitting re-uploaded, labelled with the other content language.
    second = upload_exam(db_client, bilingual_paper_pdf(), exam_code, language="en")
    for document_id in (first, second):
        from tests.test_document_processing import run_worker

        run_worker(db_session, storage, settings, FakeOcrEngine())
        # Same sitting: same confirmed date and shift.
        dated = db_client.put(
            f"{URL}/{document_id}/paper-date",
            json={"exam_date": "2026-07-02", "exam_shift": 1},
        )
        assert dated.status_code == 200, dated.text
        for q in questions_of(db_client, document_id):
            patched = db_client.patch(
                f"/api/v1/questions/{q['id']}",
                json={"topic_id": topic_id, "verification_status": "verified"},
            )
            assert patched.status_code == 200, patched.text

    # The second upload is another set of the same sitting.
    marked = db_client.put(f"{URL}/{second}/details", json={"duplicate_of_id": str(first)})
    assert marked.status_code == 200, marked.text
    # The Hindi question is a translation of the English one in the first upload.
    first_questions = questions_of(db_client, first)
    second_questions = questions_of(db_client, second)
    linked = db_client.put(
        f"/api/v1/questions/{second_questions[0]['id']}/translation-of",
        json={"question_id": first_questions[0]["id"]},
    )
    assert linked.status_code == 200, linked.text

    report = repeats(db_client, exam_code)
    by_name = {t["name"]: t for t in report["topics"]}
    # One sitting, not two, and the translation/duplicate never double-count.
    assert by_name["GK"]["confirmed"]["papers"] == 1
    assert report["similar_groups"] == []


# --- A4: ambiguous answer key stays unresolved -----------------------------------------------


def test_restarted_numbering_with_a_number_only_key_stays_unresolved() -> None:
    import pypdfium2 as pdfium

    document = pdfium.PdfDocument(section_restart_numbering_pdf())
    text = document[0].get_textpage().get_text_bounded()
    result = segment([PageText(1, text)], expected_options=4)

    codes = {i.code for i in result.document_issues}
    assert IssueCode.ANSWER_KEY_AMBIGUOUS in codes
    # No question got an answer: ambiguous keys must not reach scoring.
    assert all(q.answer_position is None for q in result.questions)
    assert [q.number for q in result.questions] == [1, 2, 1, 2]


# --- A5: same-method retrieved, different-operation kept out (increment 3) -------------------


def test_explicit_section_keys_answer_only_the_named_section() -> None:
    text = "\n".join(
        [
            "Section A",
            "Q.1 First question?",
            "(a) X (b) Y",
            "Section B",
            "Q.1 Second question?",
            "(a) X (b) Y",
            "Answer Key: Section B",
            "1-(2)",
            "Answer Key: Section A",
            "1-(1)",
        ]
    )
    result = segment([PageText(1, text)], expected_options=2)
    assert [q.answer_position for q in result.questions] == [1, 2]


def test_booklet_key_requires_the_matching_booklet() -> None:
    text = "\n".join(
        [
            "Q.1 Which word is printed first?",
            "(1) red (2) green",
            "Answer Key: Set A",
            "1-(1)",
            "Answer Key: Set B",
            "1-(2)",
        ]
    )
    assert segment([PageText(1, text)], expected_options=2).questions[0].answer_position is None
    assert (
        segment([PageText(1, text)], expected_options=2, booklet="B").questions[0].answer_position
        == 2
    )


def test_same_method_links_while_a_different_operation_stays_out() -> None:
    from app.domain.similarity import StemItem, similar_groups

    rise_fall = "A price rises by 20% and then falls by 10%. Find the net change."
    fall_rise = "A population falls by 5% and then rises by 12%. Find the net change."
    marked_price = (
        "A shopkeeper sells an article at Rs 720 after a discount of 10%. Find the marked price."
    )
    selling_price = (
        "A shopkeeper sells an article at Rs 720 after a discount of 10%. Find the selling price."
    )
    items = [
        StemItem(1, "paper-a", "pct", rise_fall),
        StemItem(2, "paper-b", "pct", fall_rise),
        StemItem(3, "paper-c", "pct", marked_price),
        StemItem(4, "paper-d", "pct", selling_price),
    ]
    groups = similar_groups(items)
    # The successive-change pair shares the method: it must be a group.
    assert any({1, 2} <= set(g) for g in groups)
    # Similar words, different operation: it must NOT be a confirmed model group.
    assert not any({3, 4} <= set(g) for g in groups)


# --- A6: partially readable PDF keeps usable pages and explains the rest ---------------------


def test_a_partially_readable_pdf_keeps_its_readable_pages_and_flags_the_rest(
    db_client: TestClient, db_session: Session, storage: LocalDocumentStorage, settings: Settings
) -> None:
    document_id = upload_exam(db_client, mixed_pdf(), "SSC_CGL")
    from tests.test_document_processing import run_worker

    run_worker(db_session, storage, settings, FakeOcrEngine(mode="failed"))

    document = db_client.get(f"{URL}/{document_id}").json()
    assert document["status"] == "completed"
    assert document["needs_review_count"] == 1  # only the scanned page is flagged
    pages = db_client.get(f"{URL}/{document_id}/pages").json()["items"]
    by_method = {p["page_number"]: p for p in pages}
    assert by_method[1]["method"] == "text"
    assert "ocr_failed" in by_method[2]["review_reasons"]
    # The readable page still produced study material.
    found = questions_of(db_client, document_id)
    assert found, "the clean page's questions must survive"
