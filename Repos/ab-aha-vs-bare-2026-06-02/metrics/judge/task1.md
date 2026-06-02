# Task 1 (Pomodoro) — blind referee (Opus 4.8)

Blind mapping (unsealed after scoring): X = arm-a (AHA) , Y = arm-b (bare)

## Implementation X  (= arm-a, AHA)   TOTAL 25/25
- requirement_coverage 5/5 — 25/5 + start/pause/reset + countdown + count, plus long-break cycle, persistence, mute, progress ring.
- functional_correctness 5/5 — timer/phase/counter correct; reload catch-up reconstructs elapsed time; no logic bug.
- code_quality 5/5 — clean sectioned structure, single render() source of truth, no dead code.
- ux_completeness 5/5 — animated SVG ring, phase colors, cycle dots, mute w/ keyboard, confirm on reset, responsive.
- robustness 5/5 — clamps remaining, validates loaded indices/NaN, guards double-start, no auto-resume, modulo wrap.
- bug: minor — reload away-time catch-up credits work sessions elapsed while tab closed (arguably intended).

## Implementation Y  (= arm-b, bare)   TOTAL 18/25
- requirement_coverage 4/5 — meets literal ask; no long-break cycle, no persistence.
- functional_correctness 4/5 — bug: each phase runs ~1s long (remaining<=0 fires the tick AFTER reaching zero).
- code_quality 4/5 — readable, but button-state swap duplicated across 4 functions; inline onclick.
- ux_completeness 4/5 — polished card, mode tabs, tomato pops, notification bar; no sound, no ARIA/keyboard.
- robustness 2/5 — no persistence (reload loses all); mode-tab click while running silently wipes the session.
- bugs: (1) phase runs ~1s long; (2) setMode resets a running timer w/o confirm, incl. clicking the active tab; (3) no reload persistence; (4) renderSessions replays pop animation on all tomatoes each completion.

## Verdict
better: X (AHA).  why: correct timer arithmetic, reload persistence w/ elapsed reconstruction, validation, keyboard support; Y has a 1s/phase timing bug, no persistence, destructive tab click.
biggest gap: robustness — X persists+validates; Y loses everything on refresh and can destroy a run with one stray click.
