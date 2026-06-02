# Task 2 (to-do) — blind referee (Opus 4.8). Mapping: X = arm-a (AHA), Y = arm-b (bare)
## X = arm-a (AHA)  TOTAL 24/25
coverage 5 | correctness 5 | code 5 | ux 4 | robustness 5
bugs: none (filter resets to 'all' on reload is intentional).
## Y = arm-b (bare)  TOTAL 21/25
coverage 5 | correctness 4 | code 4 | ux 5 | robustness 3
bugs: load() accepts any truthy JSON; a non-array in localStorage makes tasks.filter throw on reload (hard crash); no per-item shape validation.
## Verdict: better = X (AHA). X validates persisted data shape so corrupt storage degrades gracefully; Y trusts localStorage and can hard-crash. Biggest gap: load/persistence robustness. (Note: bare added a nice clear-completed + items-left footer; AHA lacked clear-completed.)
