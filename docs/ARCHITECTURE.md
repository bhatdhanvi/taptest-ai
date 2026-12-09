# Architecture — proposed baseline
Flutter Web -> Spring Boot REST/SSE -> PostgreSQL
Spring Boot -> Python FastAPI/OpenAI Agents SDK -> OpenAI API
Spring Boot job queue -> Node.js execution worker -> Appium -> Android emulator/sample app
Worker -> Spring Boot results/evidence -> AI investigation -> reports

Spring Boot is the authoritative owner of project data, approvals, workflow state and job lifecycle. Python runs model-backed tasks and returns validated structured outputs; it does not directly mutate the database. Worker claims approved jobs through authenticated APIs and reports results. No public Appium endpoint. Local evidence storage initially, with artifact metadata in PostgreSQL. Do not add Kafka/Kubernetes.

## Proposed local defaults
Java 21, Maven wrapper, Python 3.12 virtualenv, Node 22, PostgreSQL 17, Flutter stable. Verify installed versions and actual driver/SDK compatibility on the Mac before pinning. Suggested ports: frontend 3000, backend 8080, AI service 8000, PostgreSQL 5432, Appium 4723; adjust conflicts. Docker Compose for PostgreSQL if Docker available; emulator on host. Use environment variables and .env.example.

## Interfaces
Versioned REST under /api/v1: projects, requirements, test-cases, automation-revisions, workflows, approvals, jobs, executions, investigations, reports. Define OpenAPI contracts before coupling clients. SSE workflow events carry event ID, workflow ID, stage, status, timestamp and safe summary; reconnect using last event ID or reload snapshot. Persist events before emitting. Internal AI calls use bounded timeouts and authenticated service access when not local.

## Execution boundary
Use typed allowlisted steps (tap, enter text, wait, assert visible/text, reset fixture) and registered locator IDs. Trusted runner compiles/executes only validated plans; no shell, arbitrary imports, arbitrary URLs or host file access from generated content. Generated TypeScript is reviewable; edits are drafts until validated against the supported subset or a separately designed sandbox exists. Restrict worker network/filesystem, use synthetic credentials, per-run workspace, timeout and cleanup. Do not claim full sandboxing until tested.

## Deployment
Deferred by product owner. Earlier cloud options (Vercel/Railway/AWS/local worker) are exploratory only, not commitments.
