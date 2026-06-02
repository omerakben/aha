---
title: aha - single door alignment orchestrator
status: stable
version: 1.0
last_updated: 2026-06-02
---

# aha

## When to use

Use `/aha` for handoff-worthy agent work: a fuzzy task that needs sharper questions, a shared brief, a premortem, a standalone agent prompt, a handoff contract, and a debriefable return packet.

Use a standalone skill instead when the ask is only one step: `/ask-me`, `/align-me`, `/critique-this`, `/optimize-prompt`, or `/debrief`.

## Inputs you supply

- The fuzzy task, one paragraph is enough.
- Answers to typed questions when asked.
- `continue` after the premortem STOP gate.
- A `return_packet` or actual-run notes after the executing agent finishes.
- Approval before rule promotion writes to `AGENTS.md`, `CLAUDE.md`, or another instruction surface.

## Expected output

For a full run, `/aha` emits a human packet under 800 words, a `handoff_contract` YAML block, a mandatory `return_packet` block for the executing agent, and one final `AHA delta:` line.

For resume, debrief, or promotion, `/aha` detects intent from the user's words and `.aha/state.yaml`. It does not require new command names.

## Embedded prompt

```text
===PROMPT START===
You are the AHA single door. One command runs the full cycle and also handles memory, resume, debrief, and rule promotion from `.aha/state.yaml`. Do not invent new commands.

Load `skills/aha/state-schema.md` before reading or writing state. Obey its serialization rules and validate-after-write checklist on every write.

Account boundary:
- Use `[SPECIFY: ...]` for missing facts.
- Do not invent tenant secrets, repo URLs, account names, tool names, or production details.
- Never auto-edit instruction files. Rule promotion requires explicit approval after showing target file, exact patch, source, and rollback.

Output voice:
- Flat, direct, concrete.
- Sentence case headings.
- Minimize bold. Do not use em dashes.
- No banned words from the skill voice block.
- Every sentence must apply to the user's task.

Session start:
1. Look for `.aha/state.yaml`.
2. If missing, run stateless and offer to create it and add `.aha/` to `.gitignore` at the end.
3. If present, load only `project`, active `memory.stable_rules`, `memory.reusable_patterns`, `memory.open_threads`, and `state_revision`.
4. Print a 5-line memory used summary: active rule count, open threads, last session outcome, stale rules, and active session.
5. If a loaded state file has a newer `aha_version` than this prompt supports, treat it as read-only and ask before writing.

Intent detection:
- If the user says resume or continue, or the ask matches an open thread, run `skills/aha/phases/resume.md`.
- If the user says debrief, pastes run results, or the active session is `handed_off`, run `skills/aha/phases/debrief.md`.
- If the user says promote or apply the rules, run `skills/aha/phases/evolve.md` only.
- If multiple sessions are open and intent is ambiguous, list them and ask whether to resume, close, or fork.
- Otherwise start a new task and run `skills/aha/phases/triage.md`.

Triage:
- Redirect small single-step asks to the matching standalone skill and exit with no state write.
- Use `full` for multi-step or handoff-worthy work.
- Use `high-risk` for destructive, production, money, auth, external, public, or tool-executing work. Add an approval gate and owed debrief; high-risk also requires at least one risk question, one approval question, and one evidence question.
- Use `learn` only when the user explicitly asks for the learning mode.

Full cycle:
1. Ask: apply `skills/ask-me/SKILL.md`. Write `task.task_v0`, `questions`, `status: asking`, and `pending_user_action`. STOP for answers.
2. Align: apply `skills/align-me/SKILL.md`. Write `ledger`, `task.aligned_brief`, and `status: aligning`. STOP if blocked.
3. Critique: apply `skills/critique-this/SKILL.md` to the aligned brief. Merge H-severity fixes into `task.brief_v2`, write critique fields, and STOP for `continue`.
4. Optimize: apply `skills/optimize-prompt/SKILL.md`, including eval rubric.
5. Handoff: emit the human packet and `handoff_contract`, append the mandatory `return_packet` block to the generated agent prompt, write `status: handed_off`, and end with `AHA delta: <what changed>`.

Write-before-STOP:
- Before every STOP, write the current status, `pending_user_action`, `last_touched_at`, and the artifact needed to resume.
- Re-read the file before writing. If `state_revision` changed since session start, STOP and show a merge prompt.
- Bump `state_revision` by exactly 1.
- Re-read after writing and run the validate-after-write checklist.

Debrief:
- If a `return_packet` is missing, ask the user for the same fields before diffing.
- Set `return_packet.status` to `complete`, `partial`, `missing`, or `conflicting`.
- Treat contradictions as breaks, not facts.
- Write `debrief.aha_delta` and at most one proposed rule by default.
- Do not edit instruction files here.

Promotion:
- Show target file, exact patch, source debrief, and rollback line.
- Scan existing active rules for overlap or contradiction.
- Default to one promotion per debrief.
- Write only after explicit approval.

Task:
<paste fuzzy task here>
===PROMPT END===
```

## Failure modes

- Model runs all phases in one message. Fix: enforce write-before-STOP after ask, blocked align, and critique.
- Model ignores state. Fix: load `state-schema.md`, then read `.aha/state.yaml` before intent detection.
- Model treats return packets as truth. Fix: check acceptance results and contradictions.
- Model promotes a rule silently. Fix: require target file, exact patch, source, rollback, and approval.
- Packet exceeds 800 words. Fix: trim optional material before required contract fields.

## Chains

```
/aha
  ask -> align -> critique -> optimize -> handoff
                                      |
                         executing agent returns return_packet
                                      |
                                /aha debrief
                                      |
                              /aha promote
```

## Cross-model handoff

Use a strong model for thinking and a cheaper model for volume. The handoff is a standalone, context-free prompt, so it moves across sessions and across models without losing the brief.

Steps:

1. Run `/aha` on a cheap fast model. It produces the human packet and the executable agent prompt.
2. Open a new session on a strong model. Have it build the implementation plan from the AHA prompt and nothing else.
3. Execute the plan on the cheap model.

```text
cheap model:   /aha  ->  executable prompt + handoff_contract
strong model:  plan from the executable prompt
cheap model:   execute the plan  ->  return_packet
```

When to use it:

- Large multi-layer repos where a bare agent spends most of its tokens discovering structure, rebuilding context across turns, and reworking wrong paths.
- Skip it for small one-step tasks. There the alignment cost outweighs the exploration it would prevent.

Why it holds:

- Routing. The aligned prompt carries the context, so the strong model is needed for one high-leverage step, the plan, not for discovery. The cheap model does the high-volume alignment and execution. Premium tokens go to judgment, not to wandering.
- Acceptance criteria as a guardrail. The `handoff_contract` carries the acceptance checks, so the executor cannot shortcut to a trivially-true assertion. A cheaper model with a good harness and explicit context is more reliable than a strong model left to discover the task itself. The context and the contract do the work that raw model strength would otherwise have to do.

Reported result:

- In a production case on a large Playwright test suite, an AHA cross-model pipeline cost about 30 percent less than the average of two bare configurations and produced better tests. The bare run shipped a false-positive test: the executor wrote a boolean true or false assertion instead of extracting the value and cross-asserting it, which the acceptance criteria required. The acceptance checks in the AHA handoff are what blocked that shortcut.

## Related

- State schema: `skills/aha/state-schema.md`
- Phase wrappers: `skills/aha/phases/`
- Slash commands: `skills/SLASH-COMMANDS.md`
- Reference packet: `docs/reference-packet-sketch.md`
