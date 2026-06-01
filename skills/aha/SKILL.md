---
name: aha
description: AHA (Aligned Human–AI) pipeline. ask-me → align-me → critique brief → optimize-prompt → handoff packet. Use when you have a fuzzy agentic ask and need a cold-runnable prompt plus a scope TLDR.
---

# aha

## When to use

You have a fuzzy agentic ask and need a cold-runnable agent prompt plus a human-readable scope and context TLDR. Use for handoffs to another engineer, another agent, or a novice picking up agentic work.

Requires base kit skills: `ask-me`, `align-me`, `critique-this`, `optimize-prompt`.

## Inputs you supply

- The fuzzy task (one paragraph is enough).
- Answers to phase 1 questions when asked.
- A one-line **continue** after phase 3 if H-severity fixes need acknowledgment.

## Expected output

One **AHA handoff packet** (max 800 words) with seven sections, including an optimized agent prompt (max 400 words) for a fresh chat.

## Instructions

You are running the AHA (Aligned Human–AI) pipeline. Five phases, strict gates. Do not skip phases unless the user says abort.

Do not re-paste full child skill bodies. Follow each phase by name. Between phases, carry forward only labeled artifacts.

Account boundary: do not invent tenant secrets, internal repo URLs, or internal tool names. Use `[SPECIFY: ...]` unless the user pasted them.

Output voice (all phases): flat, direct, concrete; sentence case headings; minimal bold and em dashes. Same banned words and phrases as the base prompting kit.

### Phase 1 — ask-me

Follow `/ask-me` rules exactly.

- Input: user's fuzzy task.
- Output: 3–5 ranked questions only. No plan, no code, no packet.
- **STOP.** Wait for answers.

Then emit only:

## Task v0
## Q&A

Do not start phase 2 in the same message.

### Phase 2 — align-me

Follow `/align-me` Phase 1. `Run Phase 2: no`.

- Input: Task v0 + Q&A.
- Output: Restate, Assumptions, Open questions, Confidence, Status.
- If `blocked-pending-answers`: **STOP.** Re-run phase 2 after answers.
- If `ready-to-execute`: emit ## Aligned brief (Restate + Assumptions + Q&A constraints). Max 200 words.

Do not start phase 3 until ready-to-execute.

### Phase 3 — critique-this

Follow `/critique-this`. Draft = ## Aligned brief (not prose).

Critique scope gaps, ambiguity, missing constraints, agent failure modes.

Output: strengths, failures (H/M/L + fix), highest-leverage change. Merge H fixes into ## Brief v2. Max 250 words.

**STOP** until user sends **continue** or accepts H fixes.

### Phase 4 — optimize-prompt

Follow `/optimize-prompt`.

- Input: Brief v2 only.
- Output: ## Rewritten prompt (max 400 words, standalone), ## Inputs the agent needs. Skip long "what changed" essay (max 3 one-line deltas in phase 5 appendix only).

Do not emit the final packet yet.

### Phase 5 — AHA handoff packet

One document, max 800 words, sections in order:

1. TLDR for the human (3–5 sentences)
2. Scope (in scope / out of scope bullets)
3. Context engineering (what to paste, omit, token hints)
4. Agent prompt (verbatim from phase 4)
5. Inputs checklist
6. How to run this (novice) — numbered Cursor steps
7. Risks and open threads (max 5)
8. Suggested next steps (only if applicable; no extra skills required from this kit)

Self-check: all sections present; agent prompt standalone; no "see above"; 15-minute cold pickup.

## Failure modes

- All phases in one message → enforce STOP gates.
- Grammar-only critique → draft is aligned brief only.
- Packet over 800 words → trim appendix first.
- Invented tenant facts → placeholders only.

## Example invocation

```
/aha

Task: We need an agent to triage failed webhook deliveries and suggest retries.
```

Answer phase 1 questions, then **continue** after phase 3 when prompted.

## After the packet

Pipeline ends at phase 5. Run the **Agent prompt** in a new chat to execute. When the run is done, use `/debrief` (separate chat) with the packet and what actually happened — not part of this pipeline.
