# UI/UX
Professional desktop-first SaaS web app, not primarily a chatbot. Light, dark and system modes; persistent preference. Proposed emerald accent #059669, neutral surfaces, accessible contrast, consistent typography, spacing and status semantics. Sidebar navigation, top bar, active project selector. Responsive layout and keyboard access.

| Screen | Main content and actions |
|---|---|
| Dashboard / user workspace | Active workflows, current stages, featured/recent defect candidates, test counts, coverage, execution trends, start workflow |
| Projects | Create/select/edit project; app and environment settings, locator registry |
| AI Workspace | Requirement input, start workflow, stage timeline, current agent, activity summaries, outputs, clarifications, approve/reject, cancel |
| Requirements | Requirement list/detail, acceptance criteria, ambiguity flags, traceability |
| Test Cases | Filterable dashboard, review status and separate execution status (completed/in progress/failed etc.), edit, approve, reject, coverage |
| Automation Studio | Case and locator context, TypeScript editor, plan preview, validation errors, revisions, approve execution; clearly indicate unsupported edits |
| Execution Center | Job status, per-case results, logs, screenshots, emulator evidence; rerun if supported |
| Investigations | Failure evidence, expected vs actual, probable category/cause, uncertainty, suggested action, engineer verification |
| Quality Reports | Coverage, execution summary, defects, traceability, history; export if time permits |
| Settings | Theme, environment and safe configuration; never expose API secrets |

Every screen needs loading, empty, error and success states. Mock data allowed during UI development only, clearly labelled. No fake live agent activity or fabricated charts in final demo. Show unknown metrics as unavailable rather than zero. Use real events and stored results.
