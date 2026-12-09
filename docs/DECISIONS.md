# Decision log
## Confirmed by product owner
- Product: TapTest AI, end-to-end AI-powered QA platform; mobile first.
- Multiple cooperating AI agents and visible AI workspace.
- Dashboard, requirements/test cases, automation editing, investigations and reports.
- Light and dark themes (system mode proposed).
- Codex leads implementation; owner provides approvals and environment access.
- Deployment deferred.

## Proposed baseline (validate during implementation)
- Semi-autonomous workflow with human approvals.
- Flutter Web, Spring Boot, PostgreSQL, Python/FastAPI/OpenAI Agents SDK, Node/TypeScript/WebdriverIO/Appium.
- Android sample Flutter banking app; stable locator registry and synthetic fixtures.
- Monorepo, REST/SSE, database-backed jobs, local evidence storage.
- Trusted action DSL to reduce generated-code risk; unrestricted code editing/execution deferred until safe isolation exists.
- Java 21, Python 3.12, Node 22, PostgreSQL 17; exact versions pending compatibility checks.
- Local single-user auth approach, detailed schema, model choice, cost limits and final deployment remain open.

Record new decisions with date, status, rationale and alternatives.
