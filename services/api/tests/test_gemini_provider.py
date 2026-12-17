import io
import json
import urllib.error
from email.message import Message
from typing import Any

import pytest

from app.core.config import Settings
from app.integrations.ai import AIProviderError, GeminiProvider, provider_from_settings


def test_provider_selection_keeps_claude_and_gemini_keys_separate() -> None:
    assert provider_from_settings(Settings(_env_file=None, ai_provider="gemini")) is None
    provider = provider_from_settings(
        Settings(_env_file=None, ai_provider="gemini", gemini_api_key="test-key")
    )
    assert isinstance(provider, GeminiProvider)
    assert provider.model == "gemini-4-hydrogen"
    assert provider_from_settings(Settings(_env_file=None, gemini_api_key="test-key")) is None


def test_gemini_sends_structured_request_and_returns_usage(monkeypatch: Any) -> None:
    captured: dict[str, Any] = {}

    def send(request: Any, *, timeout: float) -> io.BytesIO:
        captured["request"] = request
        captured["timeout"] = timeout
        return io.BytesIO(
            json.dumps(
                {
                    "candidates": [
                        {
                            "finishReason": "STOP",
                            "content": {"parts": [{"text": '{"answer":"two"}'}]},
                        }
                    ],
                    "usageMetadata": {
                        "promptTokenCount": 10,
                        "candidatesTokenCount": 4,
                        "thoughtsTokenCount": 2,
                    },
                }
            ).encode()
        )

    monkeypatch.setattr("urllib.request.urlopen", send)
    provider = GeminiProvider("secret", "gemini-4-hydrogen", 7)
    result = provider.complete_json(
        system="system",
        prompt="question",
        schema={"type": "object"},
        max_tokens=100,
        images=[b"image"],
    )
    assert result.data == {"answer": "two"}
    assert (result.input_tokens, result.output_tokens) == (10, 6)
    request = captured["request"]
    payload = json.loads(request.data)
    assert request.get_header("X-goog-api-key") == "secret"
    assert payload["generationConfig"]["responseJsonSchema"] == {"type": "object"}
    assert payload["contents"][0]["parts"][0]["inlineData"]["mimeType"] == "image/png"
    assert 0 < captured["timeout"] <= 7


@pytest.mark.parametrize(
    ("code", "reason", "retryable"),
    [
        (401, "provider_auth", False),
        (429, "provider_rate_limited", True),
        (503, "provider_status_503", True),
    ],
)
def test_gemini_maps_http_failures(
    monkeypatch: Any, code: int, reason: str, retryable: bool
) -> None:
    def fail(request: Any, *, timeout: float) -> None:
        raise urllib.error.HTTPError(request.full_url, code, "failure", Message(), None)

    monkeypatch.setattr("urllib.request.urlopen", fail)
    monkeypatch.setattr("app.integrations.ai.time.sleep", lambda _: None)
    with pytest.raises(AIProviderError) as caught:
        GeminiProvider("secret", "gemini-4-hydrogen", 7).complete_json(
            system="s", prompt="p", schema={}, max_tokens=10
        )
    assert (caught.value.reason, caught.value.retryable) == (reason, retryable)


def test_gemini_retries_transient_errors_before_success(monkeypatch: Any) -> None:
    calls = []
    delays: list[float] = []

    def send(request: Any, *, timeout: float) -> io.BytesIO:
        calls.append(timeout)
        if len(calls) < 3:
            raise urllib.error.HTTPError(request.full_url, 503, "unavailable", Message(), None)
        return io.BytesIO(
            b'{"candidates":[{"finishReason":"STOP","content":{"parts":[{"text":"{}"}]}}]}'
        )

    monkeypatch.setattr("urllib.request.urlopen", send)
    monkeypatch.setattr("app.integrations.ai.time.sleep", delays.append)
    result = GeminiProvider("secret", "gemini-4-hydrogen", 7).complete_json(
        system="s", prompt="p", schema={}, max_tokens=10
    )
    assert result.data == {}
    assert len(calls) == 3
    assert delays == [0.5, 1.0]


def test_gemini_does_not_retry_authentication_failure(monkeypatch: Any) -> None:
    calls = []

    def fail(request: Any, *, timeout: float) -> None:
        calls.append(timeout)
        raise urllib.error.HTTPError(request.full_url, 401, "unauthorized", Message(), None)

    monkeypatch.setattr("urllib.request.urlopen", fail)
    with pytest.raises(AIProviderError):
        GeminiProvider("secret", "gemini-4-hydrogen", 7).complete_json(
            system="s", prompt="p", schema={}, max_tokens=10
        )
    assert len(calls) == 1


@pytest.mark.parametrize(
    ("reply", "reason"),
    [
        ({"candidates": [{"finishReason": "MAX_TOKENS"}]}, "truncated"),
        ({"candidates": [{"finishReason": "SAFETY"}]}, "refused"),
        (
            {"candidates": [{"finishReason": "STOP", "content": {"parts": [{"text": "[]"}]}}]},
            "invalid_json",
        ),
        ({"candidates": []}, "invalid_json"),
    ],
)
def test_gemini_handles_incomplete_or_invalid_output(
    monkeypatch: Any, reply: dict[str, Any], reason: str
) -> None:
    monkeypatch.setattr(
        "urllib.request.urlopen", lambda request, timeout: io.BytesIO(json.dumps(reply).encode())
    )
    with pytest.raises(AIProviderError) as caught:
        GeminiProvider("secret", "gemini-4-hydrogen", 7).complete_json(
            system="s", prompt="p", schema={}, max_tokens=10
        )
    assert caught.value.reason == reason
