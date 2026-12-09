# Implementation roadmap
30-day proposed schedule, not a guarantee. Reprioritize around one working vertical slice early.
- Days 1–3: inspect environment, initialize Git and Flutter/Spring/Python projects, PostgreSQL, health endpoints, local run instructions, theme shell. Smoke-test connectivity.
- Days 4–8: project/requirement/case CRUD, migrations, locator registry, UI navigation; build minimal sample app and prove one handwritten Appium test early to de-risk execution.
- Days 9–13: requirement/design/reviewer agents, typed outputs, durable workflow, approvals, SSE and AI workspace.
- Days 14–18: automation plan generation, trusted runner/compiler, script preview/editing, validation and revision approval.
- Days 19–22: job claiming, real emulator runs, evidence, cancellation and execution UI.
- Days 23–26: investigation, reporting, traceability and reruns if feasible.
- Days 27–30: measured evaluation, security checks, bug fixes, demo and documentation. Deployment only after owner approval.

## Definition of done per milestone
Builds run, relevant tests pass or failures documented, real integration demonstrated where applicable, docs updated, no secrets committed. Report commands and results. Do not silently skip failures. Commit only when authorized or requested.

## First task
Inspect tools and repository, identify blockers, propose exact scaffolding commands and implement foundation in small steps. Do not install system-wide dependencies or create paid resources without approval. If tools are missing, explain the minimum required action.
