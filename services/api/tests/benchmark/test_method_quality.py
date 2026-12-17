"""Development pairs covering paraphrases and plausible false matches across subjects."""

import json
from pathlib import Path

from app.domain.similarity import StemItem, similar_groups


def test_method_match_quality() -> None:
    pairs = json.loads(Path(__file__).with_name("method_pairs.json").read_text(encoding="utf-8"))
    hits = 0
    misses = []
    wrong_matches = []
    for pair in pairs:
        linked = bool(
            similar_groups(
                [
                    StemItem(1, "paper-a", "topic", pair["a"]),
                    StemItem(2, "paper-b", "topic", pair["b"]),
                ]
            )
        )
        if linked and pair["same_method"]:
            hits += 1
        elif linked:
            wrong_matches.append(pair)
        elif pair["same_method"]:
            misses.append(pair)
    print(f"{hits} true links, {len(wrong_matches)} false links, {len(misses)} missed links")
    assert not wrong_matches, wrong_matches
    assert hits >= 3, misses
