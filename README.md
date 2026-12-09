# TapTest AI
**From requirements to quality insights.**

An end-to-end AI-powered QA platform, with Android mobile application testing as the first implementation. Specialized agents cooperate to analyze requirements, design tests, generate automation, execute approved tests through real tools, investigate failures and produce evidence-backed reports. This covers the QA lifecycle within SDLC, not the entire SDLC.

## Start here
1. Open this folder in VS Code or a terminal.
2. Initialize Git if this is a new repository (`git init -b main`).
3. Launch Codex in this folder and submit the contents of CODEX_START.md.
4. Read docs/PROGRESS.md for the current milestone.

## Proposed stack
Flutter Web; Java 21/Spring Boot/PostgreSQL; Python/FastAPI/OpenAI Agents SDK; Node.js/TypeScript/WebdriverIO/Appium Flutter Integration Driver; sample Flutter Android banking app; REST and SSE; GitHub Actions and Docker where appropriate.

## Repository
- frontend/ — web UI
- backend/ — business APIs and durable workflow state
- ai-service/ — model-backed agents
- execution-worker/ — controlled mobile execution
- sample-app/ — synthetic banking app
- evaluation/ — fixtures and measured results
- infrastructure/ — local infrastructure
- docs/ — product and engineering specifications

This is a context starter kit, not an implemented application. Deployment is deferred.
