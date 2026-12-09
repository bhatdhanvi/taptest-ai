# Product requirements
## MVP
One complete real Android workflow against a synthetic Flutter banking app. Solo one-month challenge; prioritize the vertical slice over feature breadth.

| ID | Requirement | Acceptance criteria |
|---|---|---|
| FR-01 | Projects and app context | Create/edit/list projects; configure target app, environment, locator registry and synthetic test data. |
| FR-02 | Requirement intelligence | Accept text; extract rules and acceptance criteria with source references; flag ambiguities and request clarification. |
| FR-03 | Test design | Generate positive, negative, boundary and edge cases with preconditions, steps, expected results, priority and criterion mappings. |
| FR-04 | Test management | View/edit/approve/reject/regenerate cases; retain versions and show uncovered criteria. |
| FR-05 | Automation studio | Generate framework-specific plans and TypeScript using known locators; review/edit/validate; unsupported steps blocked. |
| FR-06 | Execution | Run approved revisions on configured Android emulator; capture per-test results, progress, logs and screenshots; persist history. |
| FR-07 | Investigation | Analyze evidence; classify probable failure, cite artifact references, state uncertainty and suggest action. Human confirms defects. |
| FR-08 | Quality reporting | Show coverage, pass/fail/blocked counts, defect candidates and traceability; derive metrics from persisted data. |
| FR-09 | Governance | Record approvals, revisions and important agent decisions; pause before execution and code changes. |
| FR-10 | Preferences | Light/dark/system themes with persistent selection. |
| FR-11 | AI workspace | Start workflows, see current agent/stage, activity, outputs, clarification and approval requests; recover from disconnect. |

## Nonfunctional requirements
Security: server-side secrets, authentication/authorization before public use, least privilege, redact evidence. Isolation: no arbitrary generated code execution. Reliability: bounded retries, timeouts, cancellation and durable state. Performance: async long-running work and progress events. Maintainability: modular services, typed schemas, tests and migrations. Observability: correlation IDs, model usage and errors. Reproducibility: retain versions, environment, fixture and evidence references. AI quality: validate structured outputs and avoid invented rules. Accessibility: keyboard navigation, contrast, responsive layout.

## Priority
Must: FR-01 through FR-11 at minimum viable depth. Should: failed-test rerun, downloadable reports. Stretch: locator repair suggestions, flaky-test detection. Future: Jira integration, arbitrary third-party apps, iOS, web/API testing, cloud devices, enterprise RBAC, autonomous fixes. Document any scope cuts.
