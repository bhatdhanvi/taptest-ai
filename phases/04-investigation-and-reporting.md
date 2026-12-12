# Phase 04 · Failure investigation and quality reporting

**Target window** · December 28–31, 2026

**Status** · Draft for review

## Outcome

A QA engineer can open a real failed run, inspect what happened, review a probable cause and trace the failure back to the acceptance criterion. By December 31, the complete workflow is available through the web workspace.

## Instructions

1. **Build evidence-based investigation.** Provide the investigation stage with the original criterion, approved case, plan revision, expected and actual observations, logs and screenshots. Return a structured failure classification, probable cause, evidence references, uncertainty and suggested next action. Support an “insufficient evidence” outcome.
2. **Build the Failure Investigation screen.** Show expected and actual behavior alongside evidence. Let a reviewer confirm or dismiss a suspected defect. Persist the reviewer decision and retain the original investigation.
3. **Build Quality Reports and the Dashboard.** Calculate counts, pass rate, approved case coverage and executed coverage from persisted records. Show uncovered criteria, recent runs and reviewed defect candidates. Define the denominator for each metric and use an unavailable state when the underlying data is missing.
4. **Connect traceability in the UI.** Link the report to the run, evidence, investigation and source criterion. Account for workflow setup failures separately from failed assertions when calculating and displaying results.
5. **Verify findings and calculations before considering export.** Add unit checks for coverage denominators, outcome totals and empty reports. Run an integration check from a seeded Android failure through evidence, investigation, reviewer decision and the persisted report. Once that flow is stable, consider a downloadable summary backed by the same report queries.

## Review checklist

- [ ] A user follows a failed transfer from the report to its screenshot, investigation and original acceptance criterion.
- [ ] The investigation cites available evidence and lets a reviewer confirm or dismiss the suspected defect.
- [ ] Dashboard and report metrics reconcile with stored results and coverage records.
- [ ] Metric calculations and the seeded investigation pass their unit and integration checks.
- [ ] The requirement-to-report workflow is ready for a clean-start rehearsal.

[Product requirements](../docs/PRD.md) · [Evaluation plan](../docs/EVALUATION_PLAN.md)
