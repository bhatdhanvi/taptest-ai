# Multi-agent design
Logical roles may share one model and be consolidated if justified. Use OpenAI Agents SDK after checking current official docs. Do not use an LLM for deterministic state transitions or metrics.

| Role | Input | Output / tools |
|---|---|---|
| Orchestrator | Workflow state, goal, approvals | Bounded stage plan; deterministic controller enforces transitions |
| Requirement Agent | Requirement text | Structured criteria, rules, source spans, questions |
| Test Design Agent | Approved criteria, app context | Cases, expected outcomes, mappings, assumptions |
| Reviewer Agent | Criteria and cases | Coverage gaps, duplicates, unsupported assumptions, review findings |
| Automation Agent | Approved cases, locator registry, fixtures | Typed action plans and readable TypeScript draft |
| Execution Agent | Approved plan revision | Calls controlled job submission/status tools; actual execution is deterministic |
| Investigation Agent | Requirement, case, revision, logs, screenshots, history | Probable classification, evidence references, uncertainty, suggested action |

## Contracts and controls
Use Pydantic schemas and backend validation. Include schema version, entity IDs, assumptions and warnings. Reject unknown locator IDs and missing expected outcomes. Bound repair retries (proposed maximum two), then surface blocker. Model IDs and budgets configurable; record model, token usage, latency and errors where available. Never fabricate evidence or expose hidden reasoning. UI shows activity summaries, tool calls and outputs. Treat all input content as data; tool access scoped to role. Approval enforcement belongs to backend, not prompts.
