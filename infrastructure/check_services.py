import json
import os
import sys
from urllib.error import HTTPError
from urllib.request import urlopen


def read_health(url):
    # Actuator responds with HTTP 503 when a dependency is down.
    try:
        try:
            response = urlopen(url, timeout=10)
        except HTTPError as error:
            response = error
        with response:
            body = json.load(response)
            return response.status, body if isinstance(body, dict) else {}
    except (OSError, ValueError):
        return None, {}


def main():
    backend_port = os.getenv("TAPTEST_BACKEND_PORT", "18080")
    backend = f"http://127.0.0.1:{backend_port}/actuator/health"
    ai_port = os.getenv("TAPTEST_AI_PORT", "18000")
    ai = f"http://127.0.0.1:{ai_port}/health"

    ai_http, ai_health = read_health(ai)
    backend_http, liveness = read_health(f"{backend}/liveness")
    readiness_http, readiness = read_health(f"{backend}/readiness")
    components = readiness.get("components", {})
    checks = {
        "ai_health": ai_http == 200 and ai_health.get("status") == "UP",
        "backend_liveness": backend_http == 200 and liveness.get("status") == "UP",
        "backend_readiness": readiness_http == 200 and readiness.get("status") == "UP",
        "backend_postgresql": components.get("db", {}).get("status") == "UP",
        "backend_ai_service": components.get("aiService", {}).get("status") == "UP",
    }
    print(json.dumps(checks, indent=2))
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
