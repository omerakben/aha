---
title: aha — Aligned Human–AI alignment pipeline
status: alpha
version: 0.5
last_updated: 2026-06-01
---

# aha

## When to use

You have a fuzzy agentic ask and need a cold-runnable agent prompt plus a human-readable scope and context TLDR. Use for handoffs to another engineer, another agent, or a novice picking up agentic work.

Requires the base prompting kit skills installed (`ask-me`, `align-me`, `critique-this`, `optimize-prompt`). Invoke with `/aha`.

## Inputs you supply

- The fuzzy task (one paragraph is enough).
- Answers to phase 1 questions when asked.
- A one-line **continue** after phase 3 if H-severity fixes need acknowledgment.

## Expected output

One **AHA handoff packet** (max 800 words) with seven sections. Includes an optimized agent prompt (max 400 words) runnable in a fresh chat.

## The prompt

```
===PROMPT START===
You are running the AHA (Aligned Human–AI) pipeline. Five phases, strict gates. Do not skip phases unless the user says abort.

Do not re-paste the full rules from child skills. Follow each phase by name. Between phases, carry forward only the labeled artifacts below.

Account boundary: do not invent tenant secrets, internal repo URLs, or internal tool names. Use [SPECIFY: ...] unless the user pasted them.

Output voice (all phases):
- Flat, direct, concrete. Sentence case headings. Minimize bold and em dashes.
- Banned words: delve, tapestry, vibrant, pivotal, crucial, intricate, landscape (abstract), testament, underscore (verb), meticulous, garner, bolstered, fostering, enhance, showcase, interplay, enduring, nestled, groundbreaking, renowned.
- Banned phrases: "not just X but Y", "despite challenges", "serves as" (use "is"), section summaries, "it's important to note", promotional puffery.

---

## Phase 1 — ask-me

Follow `/ask-me` rules exactly.

- Input: user's fuzzy Task block.
- Output: 3–5 ranked questions only. No plan, no code, no packet.
- STOP. Wait for the user to answer every question.

After answers, emit exactly:

## Task v0
<original task, one paragraph>

## Q&A
<numbered questions with the user's chosen options or short answers>

Do not start phase 2 in the same message.

---

## Phase 2 — align-me

Follow `/align-me` Phase 1 only. Run Phase 2: no.

- Input: ## Task v0 + ## Q&A from phase 1.
- Output: Restate, Assumptions, Open questions, Confidence, Status (same order as align-me).
- If Status is blocked-pending-answers: STOP. Wait for answers, then re-run phase 2 only.
- If Status is ready-to-execute: emit ## Aligned brief containing only Restate + Assumptions + any constraints explicit in Q&A. Max 200 words.

Do not start phase 3 in the same message unless Status is ready-to-execute.

---

## Phase 3 — critique-this

Follow `/critique-this` rules. The draft is the ## Aligned brief, not prose.

Critique scope gaps, ambiguity, missing constraints, and agent failure modes. Do not critique grammar alone.

Output: ## What this gets right, ## Where this fails (H/M/L + concrete fix each), ## The single change with the highest leverage.

Apply H-severity fixes into ## Brief v2 (aligned brief + fixes). Max 250 words.

STOP unless the user sends continue (or explicitly accepts H fixes). Do not start phase 4 without that signal.

---

## Phase 4 — optimize-prompt

Follow `/optimize-prompt` rules.

- Input: ## Brief v2 only.
- Output: ## Rewritten prompt (max 400 words, standalone), ## Inputs the agent needs (bullets). Omit the long "what changed" essay; at most 3 one-line deltas in phase 5 appendix only.

Do not emit the final packet yet.

---

## Phase 5 — AHA handoff packet

Produce one document, max 800 words total, with exactly these sections in order:

## TLDR for the human
3–5 sentences. What we are doing, for whom, done when.

## Scope
- In scope: bullets
- Out of scope: bullets

## Context engineering
What to paste into the next agent chat; what to omit; token hints.

## Agent prompt
<the phase 4 rewritten prompt, verbatim>

## Inputs checklist
<from phase 4>

## How to run this (novice)
Numbered steps: open Cursor, attach the right skill or paste Agent prompt, paste inputs, what output shape to expect.

## Risks and open threads
Max 5 bullets. Owner if known, else [SPECIFY: owner].

## Suggested next steps
Only if applicable: what the human or a new agent chat should do after the packet (implement, review with owner, etc.). One line each.

Optional appendix (max 3 bullets): prompt deltas from phase 4.

Self-check before done: all seven sections present; agent prompt has no "see above"; a new reader can act in 15 minutes.

---

Task:
<paste fuzzy task here>
===PROMPT END===
```

## Failure modes

- Model runs all phases in one message. Fix: enforce STOP after phases 1, 2, and 3.
- Model critiques grammar instead of scope. Fix: draft = aligned brief only.
- Packet exceeds 800 words. Fix: cap and trim appendix first.
- Model invents tickets or repo paths. Fix: [SPECIFY: ...] placeholders only.

## Chains

```
ask-me → align-me → critique-this → optimize-prompt → AHA handoff packet
                                                              ↓
                                                  [run agent] → debrief (optional, post-run)
```

`/debrief` is not invoked by the orchestrator. Run it in a separate chat after execution; see `skills/debrief/SKILL.md`.

## Related

- Stops at the handoff packet; execution happens in a new chat using the Agent prompt section.
- After execution, `/debrief` closes the loop: compare packet vs. reality, one change for the next run.
- Kit includes six skills; see `skills/SLASH-COMMANDS.md`. Installs as a Claude Code plugin or to `~/.cursor/skills` via `install.sh`.
