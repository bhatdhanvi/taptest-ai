# Phase 03 · Approved automation to real execution

**Target window** · December 22–27, 2026

**Status** · Draft for review

## Outcome

Approved test cases become validated automation plans. A user can review and approve an exact plan revision, run it on Android, and inspect the resulting logs and screenshots.

## Instructions

1. **Register the execution context.** Record the sample build, emulator target, fixture reset behavior and stable locator IDs. Pass that context and the approved case revision to the automation generation stage.
2. **Generate typed plans and validate them.** Limit plans to supported actions such as tap, enter text, wait and assert. Check each plan against its schema, the locator registry and the target environment. In Automation Studio, label the plan as editable and the generated TypeScript as a read-only preview. Validate and approve the new revision after supported plan edits. The trusted runner executes the validated actions through WebdriverIO and Appium.
3. **Queue execution asynchronously.** Have the backend return a job ID after accepting the exact approved plan revision for the approved target. Preserve links to the case and criterion revisions. Have the worker claim jobs safely, apply timeouts and make repeated submission or result updates idempotent. Publish persisted execution events through the SSE mechanism introduced in Phase 2.
4. **Run on the emulator and show evidence.** Have the worker reset the synthetic fixture, run the approved actions, record actual and expected observations, and attach logs and screenshots. Show queued, running and completed activity in Execution Center while users continue working in the browser. Record setup and transport problems as blocked runs and assertion failures as failed tests.
5. **Verify controls before considering reruns.** Add unit checks for schema and locator validation and integration checks for exact-revision approval, job handling, event delivery and evidence storage. Once the required Android run is stable, consider a failed-test rerun that reuses the approved revision with a fresh fixture and a new run record.

## Review checklist

- [ ] An approved case produces a valid plan that can be reviewed and approved in Automation Studio.
- [ ] The worker rejects unsupported actions or unregistered locators. A changed revision requires validation and approval before it can run.
- [ ] A run started in Flutter Web reaches the real Android emulator and displays its actual outcome in Execution Center.
- [ ] The result and its evidence link to the exact approved plan, case revision and target.
- [ ] The browser can navigate while a run proceeds and recover its progress after reconnecting.

[Execution boundary](../docs/ARCHITECTURE.md#execution-boundary) · [Workflow and approvals](../docs/WORKFLOWS.md)
