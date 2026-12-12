# Architecture — proposed baseline
Flutter Web -> Spring Boot REST/SSE -> PostgreSQL
Spring Boot -> Python FastAPI/OpenAI Agents SDK -> OpenAI API
Spring Boot job queue -> Node.js execution worker -> Appium -> Android emulator/sample app
Worker -> Spring Boot results/evidence -> AI investigation -> reports

Spring Boot is the authoritative owner of project data, approvals, workflow state and job lifecycle. Python runs model-backed tasks and returns validated structured outputs; it does not directly mutate the database. Worker claims approved jobs through authenticated APIs and reports results. No public Appium endpoint. Local evidence storage initially, with artifact metadata in PostgreSQL. Do not add Kafka/Kubernetes.

## Phase 1 local foundation

The root Docker Compose stack runs PostgreSQL 17, Spring Boot on Java 21, FastAPI on Python 3.12, and the Flutter Web build on Nginx. PostgreSQL has a persistent named volume. The backend reaches both dependencies by service name on the Compose network. The web, backend, and AI endpoints publish on loopback ports 3001, 18080, and 18000 by default. The emulator and its Appium runner use the host Android SDK and ADB. [Local setup](LOCAL_DEVELOPMENT.md)

FastAPI exposes `GET /health`. Backend liveness checks the Spring process. Backend readiness uses Actuator to test the JDBC data source and call FastAPI with bounded timeouts. The separate OpenAI diagnostic calls the authenticated models list endpoint and records status, elapsed milliseconds, HTTP status and a fixed error code. Provider diagnostics will carry over to model calls in Phase 2.

## Flutter feature architecture

Use the same feature-first structure in the workspace and the Android sample.

```text
<feature>/
  domain/
    entities/       Business entities, value types, and typed results
    repositories/   Repository interfaces
    data_sources/   Data source interfaces
    use_cases/      Business operations that call repository interfaces
  data/
    models/         Storage or transport shapes and entity mapping
    data_sources/   Browser, network, database, or in-memory adapters
    repositories/   Repository implementations that use data source interfaces
  presentation/     Pages, widgets, and view models
```

- **Domain** is pure Dart. Use cases own business decisions and call repository interfaces. Repository interfaces use domain entities and results. Data source interfaces describe the inputs and outputs needed from storage using Dart or domain types.
- **Data** implements both sets of interfaces. Repository implementations call data sources and use models to translate stored or transported values into domain entities. Data source implementations own SDK calls, storage keys, and fixture storage.
- **Presentation** calls domain use cases and owns UI state, formatting, and messages. It imports domain types. App composition creates the concrete data sources, repositories, and use cases and injects them into presentation.
- **Naming** uses `*_repository.dart` for repository interfaces, `*_repository_impl.dart` for implementations, and `*_data_source.dart` for data source interfaces with a storage-specific prefix on implementations. Name models `*_model.dart`, use cases after the action they perform, and screens and view models `*_page.dart` and `*_view_model.dart`.

### Phase 1 examples

- **Android transfer** lives in `sample-app/lib/transfer/`. `LoadTransferAccount` reads the demo account. `SendTransfer` validates integer-cent amounts against the current balance and writes a debit through the repository. The in-memory data source starts each app session with the synthetic account. Android startup wires the standard use case and optionally wraps its returned confirmation for the seeded demo.
- **Web Settings** lives in `frontend/lib/features/settings/`. `LoadThemePreference` and `SaveThemePreference` use the theme repository. Its model maps the domain value to the stored string. The browser data source uses SharedPreferences. The workspace shell and its shared widgets live in `frontend/lib/app/`. The Phase 1 Dashboard is a presentation-only page while it shows the empty workspace.

## Interfaces
Versioned REST under /api/v1: projects, requirements, test-cases, automation-revisions, workflows, approvals, jobs, executions, investigations, reports. Define OpenAPI contracts before coupling clients. SSE workflow events carry event ID, workflow ID, stage, status, timestamp and safe summary; reconnect using last event ID or reload snapshot. Persist events before emitting. Internal AI calls use bounded timeouts and authenticated service access when not local.

## Execution boundary
Use typed allowlisted steps (tap, enter text, wait, assert visible/text, reset fixture) and registered locator IDs. Trusted runner compiles/executes only validated plans; no shell, arbitrary imports, arbitrary URLs or host file access from generated content. Generated TypeScript is reviewable; edits are drafts until validated against the supported subset or a separately designed sandbox exists. Restrict worker network/filesystem, use synthetic credentials, per-run workspace, timeout and cleanup. Do not claim full sandboxing until tested.

## Deployment
Deferred by product owner. Earlier cloud options (Vercel/Railway/AWS/local worker) are exploratory only, not commitments.
