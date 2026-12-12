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

## December 12, 2026 · Phase 1

- Implemented. Use Flutter 3.50.1 and Dart 3.14.0 for both clients, with named GoRouter paths and browser-local preferences for Light, Dark and System. The preference is available immediately at startup without requiring the backend.
- Implemented. Inject the standard transfer use case at Android startup. The seeded demo decorates its reported confirmation while the use case preserves the overdraft balance. Appium reinstalls the selected APK because the fixtures share one package ID and version.
- Implemented. Compile the Android sample against API 37 because the Flutter Integration Driver's Android permission dependency requires it. The Flutter target SDK setting remains independent of the compile SDK.
- Verified locally. Target Java 21 with Maven 3.9.16 and Spring Boot 4.1.1. The local JDK is 25.0.4.1. Compose defaults to PostgreSQL 17, with a native PostgreSQL 18.6 cluster used for the service check.
- Implemented. FastAPI health and Spring readiness check local service connectivity. Use a separate OpenAI models-list diagnostic with a five-second timeout and no retries for authenticated access. It records safe status and timing fields for Phase 2. The authenticated run succeeded from the Docker AI service with the local development configuration.

- Confirmed by the product owner. Use feature-first Flutter Clean Architecture with entities, use cases, repository interfaces and data source interfaces in domain. Data owns models and implements both interfaces. Presentation calls use cases, and app startup provides the concrete implementations. Transfer and Settings apply this structure.

- Confirmed by the product owner. Docker Compose is the default for local service resources. PostgreSQL 17 stores data in a named volume, and the Java, Python, and web services build and run in containers. Host Android SDK and ADB remain the integration path for the emulator and its Appium runner.
