# Workflow and approvals
1. User creates project and registers app metadata, stable Flutter keys, test fixtures and environment.
2. User submits requirement and starts workflow.
3. Requirement agent extracts criteria; pause for clarification if ambiguous.
4. Test designer generates cases; reviewer checks coverage and assumptions.
5. Human reviews and approves exact case revisions.
6. Automation agent generates plans/scripts; deterministic validation checks schema, locators and supported operations.
7. Human approves exact validated automation revision and execution environment.
8. Worker claims job, resets fixture, runs tests, captures evidence, reports outcomes.
9. Investigation agent analyzes failures; human verifies defect candidates.
10. Report computes metrics and links requirement -> criterion -> case revision -> automation revision -> execution result -> evidence -> investigation.

Proposed workflow states: CREATED, ANALYZING, NEEDS_CLARIFICATION, DESIGNING, AWAITING_CASE_APPROVAL, GENERATING_AUTOMATION, AWAITING_EXECUTION_APPROVAL, QUEUED, RUNNING, INVESTIGATING, COMPLETED, FAILED, CANCELLED. Enforce legal transitions, idempotency and optimistic locking. Edits invalidate downstream approvals. Retries are bounded; reruns create new execution records. Job leases and heartbeat prevent duplicate claims; expired jobs require safe recovery, not blind replay. Distinguish workflow failure from failed test assertions. Test execution states: NOT_RUN, QUEUED, RUNNING, PASSED, FAILED, BLOCKED, CANCELLED. Case review states separate: DRAFT, APPROVED, REJECTED.

## Example
Fund transfer: amount > 0; amount <= available balance; registered beneficiary; success confirmation. Cases: valid, zero, negative, insufficient balance, exact balance, unregistered beneficiary (only if reachable; otherwise mark blocked and explain). Fixture balance and accounts are synthetic. A success screen on an excessive transfer suggests a validation defect, not proof of actual settlement. Include seeded functional and locator failures for evaluation.
