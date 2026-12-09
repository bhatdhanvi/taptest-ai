# Evaluation plan
Use synthetic requirements and labelled failures; include fund transfer and optionally login/OTP. Create human-reviewed expected criteria and scenario sets before evaluation. Compare manual and AI-assisted work on the same tasks, disclose sample size, model, versions, timing method and limitations.

Metrics:
- Design time and human effort (minutes including review/edit).
- Criterion coverage = criteria mapped to approved relevant cases / total criteria. Also report executed coverage separately.
- Case validity = human-accepted relevant cases / generated cases.
- Script validation rate = valid plans / generated plans.
- Executability = runs reaching a meaningful assertion / attempted runs; separate pass rate from executability.
- Failure classification accuracy = correct labels / labelled failures, with confusion matrix and unknown category.
- Investigation time and evidence correctness.
- Token usage and cost per workflow, using actual usage and applicable pricing.

Seed known functional defects, locator mismatch, environment failure and assertion/test-data failure. Keep expected labels separate from agent inputs. Report failures and false positives. Do not fabricate results or claim generalization from small samples. Store fixtures, run records and evaluation scripts in evaluation/.
