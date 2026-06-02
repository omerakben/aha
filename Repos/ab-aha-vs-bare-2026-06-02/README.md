# AHA A/B test — align-then-build vs build-direct

Experiment date: 2026-06-02. Model held constant: claude-sonnet-4-6 (every builder and AHA
alignment agent). Referee: Opus 4.8, blind. Design spec (local-only): docs/superpowers/specs/2026-06-02-aha-ab-test-design.md

## Question
What does the AHA framework actually buy? AHA is a planning layer (ask -> align -> critique ->
optimize -> handoff) whose output is an aligned executable prompt; the build happens downstream.
So: Arm A = run AHA on a fuzzy prompt, then a Sonnet builder executes the aligned prompt. Arm B =
a Sonnet builder executes the raw prompt directly. Same model. Measure cost, time, resource use, quality.

## Layout
- prompts/        the shared moderately-specified starting prompt per task (both arms start here)
- gate-answers/   the maestro's live answers to AHA's ask-phase gate, per task
- arm-a/taskN/00-aha/   AHA artifacts: ledger, critique, executable-prompt, handoff-packet
- arm-a/taskN/app/      Arm A built product
- arm-b/taskN/app/      Arm B built product
- metrics/raw/tokens.md exact per-agent token + USD table
- metrics/judge/        blind referee cards + blind-key (X/Y -> arm mapping)
- metrics/screenshots/  runtime screenshots
- RESULTS.md            scorecard, runtime verification, aggregate, verdict

## Headline
Cost A/B 4.6x. Quality 68 vs 61 (/75). AHA won Pomodoro + To-do (robustness/scope surfaced at the
ask gate), lost Tip splitter (alignment over-specified penny reconciliation; build dropped the
remainder -> silent money loss). AHA is a requirements amplifier: it pays when unstated intent
matters and the human answers well; it backfires when alignment adds ambition the build botches.

## Reproduce
Each agent's exact prompt is in RESULTS.md / this folder. Tokens were summed from each subagent's
transcript JSONL (~/.claude/projects/<proj>/<session>/subagents/agent-*.jsonl), USD-weighted at
Sonnet 4.6 rates. To view an app: `python3 -m http.server` in this dir, open arm-a|b/taskN/app/index.html.
