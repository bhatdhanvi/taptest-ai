# Phase 02 · Requirements to approved test cases

**Target window** · December 17–21, 2026

**Status** · Draft for review

## Outcome

A QA engineer can submit a plain-text requirement in Flutter Web, resolve a clarification, review generated test cases and approve exact case revisions. Each approved case links back to the acceptance criteria it covers.

## Instructions

1. **Add projects and durable orchestration.** Store the project, registered Android target, requirement revision, extracted criteria, test case revisions, approval decisions and workflow events. Use the backend state machine in [Workflow and approvals](../docs/WORKFLOWS.md) to sequence stages, checkpoint outputs, and wait for clarification or approval. Use persisted workflow state to resume after an interruption.
2. **Define versioned JSON contracts for the agents.** Include the workflow and source revision IDs, relevant artifacts and clarification answers in each stage's input. Requirement analysis returns criteria with source references and questions. Test design receives those criteria and the registered app context and returns cases with criterion IDs. Review receives the criteria and draft cases and returns gaps, duplicates and unsupported assumptions. Validate outputs in the AI service and backend before persisting them or passing them to the next stage. Keep schemas and role contracts alongside the [AI agent design](../docs/AI_AGENTS.md).
3. **Instrument each model call.** Configure the model, token budget and deadline per role. Record workflow and stage IDs, model, input and output token counts when available, latency, tool-call names and outcomes, and sanitized errors. Set a bounded retry policy with one owner and at most two retries for transient failures or schema repair. Surface the blocker when the deadline or retry limit is reached.
4. **Build Projects, Requirements, AI Workspace and Test Cases.** Let users paste a requirement, answer clarifications, inspect criteria, and edit, approve or reject cases. Show uncovered criteria. Stream persisted stage events to Flutter Web using server-sent events (SSE). Show stage status, safe activity summaries and pending user actions. Resume from the last event ID after reconnect, with a REST snapshot when replay is unavailable. Keep view models, use cases, domain rules and API adapters in their respective Flutter layers.
5. **Enforce revision-aware approval.** Link approval to an immutable case revision. Create a new revision for subsequent edits and require its own approval. Preserve the historical mapping from criteria to approved cases.
6. **Test the stage boundaries and protect the input scope.** Add unit checks for state transitions and schema validation and integration checks for clarification, approval and event replay. Plain text is the MVP input. If the browser flow is stable within this phase, consider Markdown upload through the same text pipeline. Schedule PDF ingestion separately because it needs extraction and source mapping.

## Review checklist

- [ ] A user completes the requirement-to-approval flow entirely in the browser.
- [ ] A clarification pauses the workflow and reuses the user's answer when it resumes.
- [ ] Every approved case links to its criterion and exact revision. An edit produces a revision that requires fresh approval.
- [ ] The workspace restores its latest state and activity after a refresh or connection drop.
- [ ] Structured outputs, model usage, timeouts and retry exhaustion can be verified through tests and recorded diagnostics.

[Workflow and approvals](../docs/WORKFLOWS.md) · [AI agent design](../docs/AI_AGENTS.md)
