# Proposed data model
Use PostgreSQL, migrations (Flyway proposed), UUID IDs, UTC timestamps, foreign keys and indexes. Spring Boot owns persistence. Refine schema during implementation.

- Project: name, description, platform, framework.
- AppEnvironment: project, app identifier/build, device config, fixture reference.
- Locator: project/environment, stable key, strategy, screen, description, version.
- Requirement / RequirementRevision: project, text, version.
- AcceptanceCriterion: requirement revision, text, source reference.
- TestCase / TestCaseRevision: project, title, type, priority, steps, expected result, preconditions, review status.
- CriterionCaseMapping: criterion ID, case revision ID (many-to-many).
- AutomationRevision: case revision, plan JSON, TypeScript draft, validation state, content hash.
- Workflow: project, requirement revision, stage, status, version, error.
- WorkflowEvent: workflow, sequence, agent/stage, status, safe summary, timestamp.
- Approval: target type/id/revision/hash, actor, decision, timestamp, environment where applicable.
- ExecutionJob: workflow, approved revision, status, lease owner/expiry, attempt, idempotency key.
- Execution / TestResult: job, environment snapshot, case revision, outcome, expected/actual, timestamps.
- Evidence: result, type, storage key, checksum, redaction metadata.
- Investigation: result, classification, probable cause, evidence references, uncertainty, suggested action, verification state.
- ModelUsage: workflow, agent, model, tokens, latency, cost if known.
- UserPreference: actor, theme.

Reports are derived queries, not fabricated counters. Preserve immutable historical revisions and approval links. Use transactions for job claims and state transitions. Auth model for local single-user prototype vs public use remains to be decided; public access requires proper authorization.
