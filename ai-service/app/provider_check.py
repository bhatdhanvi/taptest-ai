import json
import os
from dataclasses import asdict, dataclass
from time import monotonic

from openai import APIConnectionError, APIStatusError, APITimeoutError, OpenAI, OpenAIError


@dataclass(frozen=True)
class ProviderDiagnostic:
    provider: str
    operation: str
    status: str
    duration_ms: int
    http_status: int | None
    error_code: str | None


def check_provider() -> ProviderDiagnostic:
    started = monotonic()
    api_key = os.getenv("OPENAI_API_KEY", "").strip()
    status = "failed"
    http_status = None
    error_code = None

    if not api_key:
        status = "skipped"
        error_code = "missing_api_key"
    else:
        try:
            with OpenAI(
                api_key=api_key,
                base_url="https://api.openai.com/v1",
                max_retries=0,
                timeout=5.0,
            ) as client:
                response = client.models.with_raw_response.list()
                http_status = response.status_code
                status = "succeeded"
        except APITimeoutError:
            error_code = "provider_timeout"
        except APIConnectionError:
            error_code = "provider_connection_error"
        except APIStatusError as error:
            http_status = error.status_code
            error_code = "provider_http_error"
        except OpenAIError:
            error_code = "provider_sdk_error"

    return ProviderDiagnostic(
        provider="openai",
        operation="models.list",
        status=status,
        duration_ms=round((monotonic() - started) * 1000),
        http_status=http_status,
        error_code=error_code,
    )


def main() -> int:
    diagnostic = check_provider()
    print(json.dumps(asdict(diagnostic)))
    return {"succeeded": 0, "failed": 1, "skipped": 2}[diagnostic.status]


if __name__ == "__main__":
    raise SystemExit(main())
