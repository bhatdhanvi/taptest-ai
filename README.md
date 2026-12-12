# TapTest AI
**From requirements to quality insights.**

An end-to-end AI-powered QA platform, with Android mobile application testing as the first implementation. Specialized agents cooperate to analyze requirements, design tests, generate automation, execute approved tests through real tools, investigate failures and produce evidence-backed reports. This covers the QA lifecycle within SDLC, not the entire SDLC.

## Start here

From the repository root with Docker Desktop running:

```sh
docker compose up --build -d --wait
```

Open the [web workspace](http://127.0.0.1:3001/).

- [Run locally](docs/LOCAL_DEVELOPMENT.md) for Flutter Web, the Android demo and local services.
- [Phase 1 scope and checklist](phases/01-foundation-and-android-demo.md).
- [Verification results and Android evidence](docs/PROGRESS.md).

## Stack
Flutter Web and Android, Java 21/Spring Boot/PostgreSQL, Python 3.12/FastAPI, and Node.js/TypeScript/WebdriverIO/Appium. Later phases add agent workflows through the OpenAI Agents SDK and workflow events through SSE.

## Repository
- frontend/ — web UI
- backend/ — business APIs and durable workflow state
- ai-service/ — model-backed agents
- execution-worker/ — controlled mobile execution
- sample-app/ — synthetic banking app
- evaluation/ — fixtures and measured results
- infrastructure/ — local infrastructure
- docs/ — product and engineering specifications

Phase 1 implements the local foundation and synthetic Android demo.
