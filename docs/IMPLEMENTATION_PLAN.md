# Implementation roadmap

**Demo deadline: Monday, January 4, 2027.** Start on December 12 and aim to have the complete workflow working by December 31. Use January 1–4 for evaluation, defect fixes and rehearsal.

| Phase | Target | Deliverable | Exit check |
|---|---|---|---|
| 1. Sample app and Android runner | Dec 12–16 | Flutter transfer screen, synthetic fixture, stable locators and a handwritten Appium smoke test. Bring up the platform skeleton as tooling permits. | An Android run against the sample app records a passing transfer and the expected failed assertion against the seeded defect, with a screenshot. |
| 2. Requirement to approved cases | Dec 17–21 | Persist projects, requirement revisions, criteria, cases and workflow events. Add the AI Workspace for plain-text input, clarification, case generation, review and approval. | A user submits a requirement, resolves a flagged ambiguity and approves versioned cases linked to criteria. The workflow survives a refresh. |
| 3. Approved automation to evidence | Dec 22–27 | Generate and validate allowlisted action plans against registered locators. Add Automation Studio, exact-revision approval, the execution worker and a basic Execution Center. | The workspace queues an approved revision, the worker runs it on Android, and the result and screenshot are linked to the exact revision. Edits require a new approval. |
| 4. Investigation and reporting | Dec 28–31 | Investigate failed assertions with evidence, review suspected defects, and show coverage, outcomes and traceability in the quality report. | From the report, a reviewer can open the failure, its evidence and the acceptance criterion. Totals reconcile with stored results. |
| 5. Evaluation and demo | Jan 1–4 | Evaluate against reviewed criteria and seeded failures, fix demo blockers, and document setup and the demo flow. | Repeat the complete workflow from a clean start and record the actual outcomes and any open limitations. |

Use one project, one registered Android target, one synthetic transfer flow and plain-text requirements for the demo. Give each screen enough depth to support that flow. Report export, additional input formats and advanced execution management follow once the demo path is reliable.

Bring up Android, local database tooling and model access early. The Android smoke test is the first integration gate. Phase 2 work on schemas, workflow and UI can proceed while the emulator is being set up.

## Definition of done per milestone
Builds run, relevant tests pass or failures documented, real integration demonstrated where applicable, docs updated, no secrets committed. Report commands and results. Do not silently skip failures. Commit only when authorized or requested.

## First task

Implement the transfer fixture and its acceptance tests, then get a real Appium run on Android. Record the tool versions and exact run commands in the progress log.
