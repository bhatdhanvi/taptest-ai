# Phase 01 · Flutter foundation and Android demo

**Target window** · December 12–16, 2026

**Status** · Draft for review

## Outcome

Establish two Dart and Flutter apps in the TapTest AI repository and verify the local service foundations. `frontend/` is the browser workspace for QA engineers. `sample-app/` is the Android app that TapTest AI will test. Use one synthetic fund-transfer flow to prove the Android automation path.

## Instructions

1. **Record the architecture.** Use Clean Architecture in both Flutter apps. In the Android demo, keep the screen and form state in presentation, the transfer rules and repository interface in a pure Dart domain, and the in-memory fixture in data. Wire the implementation at app startup through dependency injection. In the Flutter Web workspace, organize by feature and use presentation, application, domain, and data layers as each feature needs them. Put MVVM view models in presentation, use cases in application, and repository interfaces in the application or domain layer that owns the contract. Data implements those interfaces. Record the dependency direction and naming conventions in the architecture notes.
2. **Build the Flutter Web workspace shell.** Set up browser routes, a responsive navigation layout, shared widgets and theme tokens. Build Settings with light, dark and system themes and persist the selection. Give upcoming screens named routes so each can be reached during review.
3. **Build the Android Send money screen.** Show a $250.00 synthetic balance and one registered beneficiary, Taylor Reed. Use stable Flutter keys for the amount, recipient, submit button, balance and status. A fresh app session resets the fixture. Apply the transfer criteria for valid, exact-balance, invalid and over-balance amounts.
4. **Add a deliberate defect to a demo build.** Wire a selectable fixture through dependency injection that displays “Transfer complete” for an overdraft while preserving the displayed balance. Keep the standard transfer rule and its expected result available for comparison.
5. **Prove the Appium path.** Verify Android SDK, emulator and driver compatibility. Use a handwritten WebdriverIO/Appium smoke test against the synthetic Flutter app. Capture the build mode, expected and actual observations, test outcome and screenshot. Document the commands needed to reproduce the run.
6. **Bring up the local service foundations.** Initialize the Spring Boot backend, PostgreSQL and the FastAPI AI service using the [architecture baseline](../docs/ARCHITECTURE.md). Verify backend and AI service health endpoints, backend-to-database connectivity and backend-to-AI service connectivity. Run a minimal authenticated OpenAI API check from the development environment. Supply credentials through local environment configuration and keep them out of source and logs. Record which checks succeed and any missing prerequisites.
7. **Establish testing and AI diagnostics.** Add unit tests for the transfer rules, Flutter widget checks for the transfer form and theme selection, and integration checks for service connectivity. Record the provider check's status, duration and safe error information. Carry the same diagnostic fields into model calls in Phase 2.

## Review checklist

- [ ] The browser workspace opens, navigation works and theme selection survives a refresh.
- [ ] The Android screen and transfer rules follow the documented layer boundaries.
- [ ] A real Android run sends $20.50 and shows a $229.50 balance.
- [ ] A fresh seeded run attempts $250.01 and records a failed assertion when “Transfer complete” appears instead of “Insufficient funds.” The screenshot shows the actual outcome.
- [ ] Backend and AI health endpoints respond, the backend connects to PostgreSQL and the AI service, and authenticated OpenAI API access is verified.
- [ ] Transfer, workspace and service checks have recorded commands and outcomes.
- [ ] The architecture notes and local run instructions match the implementation.

[Architecture baseline](../docs/ARCHITECTURE.md) · [Fund-transfer workflow example](../docs/WORKFLOWS.md#example)
