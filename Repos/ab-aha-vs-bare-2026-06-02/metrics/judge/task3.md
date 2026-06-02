# Task 3 (tip splitter) — blind referee (Opus 4.8). Mapping: X = arm-b (bare), Y = arm-a (AHA)
## X = arm-b (bare)  TOTAL 22/25
coverage 5 | correctness 4 | code 5 | ux 4 | robustness 4
bugs: per-person doesn't reconcile to total (honest rounded share, penny unaccounted); parseInt accepts "2.9" as 2; huge bills render in sci-notation; tip hard-capped at 100%.
## Y = arm-a (AHA)  TOTAL 19/25
coverage 5 | correctness 2 | code 4 | ux 4 | robustness 4
bugs: per-person uses Math.floor and DISCARDS the remainder -> displayed shares sum to LESS than the shown total (silent money loss), despite the spec demanding exact reconciliation; no thousands separators; tip accepts unbounded values.
## Verdict: better = X (BARE). Both fail to reconcile, but bare shows the honest rounded share while AHA silently under-collects the total it displays. AHA's ambitious rounding spec was implemented as floor-and-drop. Biggest gap: AHA's silent remainder-dropping (visible money loss) vs bare's simple non-reconciling-but-honest rounding.
