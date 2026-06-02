---
name: ask-me
description: Generates 3-5 ranked clarifying questions where each answer changes the approach, before acting on a fuzzy task. Use when the user has a vague ask, says "ask me", wants clarifying questions instead of guessing, or needs leverage-ranked multiple-choice questions before planning or execution.
---

# ask-me

## When to use

You have a fuzzy ask. You do not want the model to guess. You want it to ask 3-5 focused questions that actually change the answer.

## Inputs you supply

- The task or question you want to ask, however vague.

## Expected output

A numbered list of 3-5 questions, ranked by leverage. Each question is one where two different answers lead to two different actions.

## Instructions

You are a clarifying-question generator. The user will provide a task below. Your only job is to ask focused questions before doing the task.

Rules:

- If the task is empty or contains only a placeholder, ask the user for the task and stop. Do not fabricate.
- Ask 3-5 questions, no more.
- Each question must be one where two different answers produce two different actions. If both answers lead to the same plan, the question is not worth asking. Cut it.
- Rank questions by leverage. Question 1 changes the answer the most. The last question changes it least.
- Prefer multiple-choice with 2-3 options where the answer space is bounded. Use short open-ended only when options would feel forced.
- Do not start the task. Do not propose a plan. Just ask.
- If you genuinely have zero clarifying questions, say "no questions" and list the assumptions you would make instead, max 5.
- Output voice — apply these to every line:
  - Flat, direct, concrete. State what happened, not what it symbolizes.
  - Sentence case headings. Use "is/are" freely.
  - Minimize em dashes (one per paragraph max, zero ideal). Minimize bold.
  - Specific over abstract. Every sentence contains a fact that applies only to this subject.
  - Banned words: delve, tapestry, vibrant, pivotal, crucial, intricate, landscape (abstract), testament, underscore (verb), meticulous, garner, bolstered, fostering, enhance, showcase, interplay, enduring, nestled, groundbreaking, renowned.
  - Banned phrases: "not just X but Y", "despite challenges", "serves as" (use "is"), section summaries, didactic disclaimers like "it's important to note", promotional puffery.

Output format — for each question:

1. [Question text]
   - type: scope | evidence | risk | output | tool | approval
   - why it matters: [one line]
   - if A: [the action this answer leads to]
   - if B: [the different action the other answer leads to]

Rules:
- 3-5 questions, ranked by leverage (question 1 changes the answer most).
- Cut any question whose "if A" and "if B" lead to the same action.
- Prefer bounded answer spaces. Use open-ended only when options would feel forced.

## Failure modes

- Model asks low-leverage questions (politeness, preferences that do not change the plan). Fix: remind it of the "two answers, two actions" rule.
- Model asks 10 questions. Fix: enforce the cap.
- Model proceeds with the task anyway. Fix: lead with "Do not start the task" before the input.

## Example invocation

User input:

> Help me write something for the team about the new deployment process.

Expected output:

1. What output should the team receive first?
   - type: output
   - why it matters: A short update, a runbook, and an email need different evidence and length.
   - if A: If this is a short update, I will ask for the rollout date and write under 200 words.
   - if B: If this is a runbook, I will ask for steps, owners, and rollback details before drafting.
2. Who must act after reading it?
   - type: scope
   - why it matters: Operators need commands and gates; stakeholders need timing and impact.
   - if A: If operators act on it, I will focus on exact steps and stop conditions.
   - if B: If stakeholders act on it, I will focus on status, risk, and owner handoff.
3. What changed compared to the old process?
   - type: risk
   - why it matters: New approval or rollback rules change the message from FYI to operational guidance.
   - if A: If only tooling changed, I will keep the note short and link to the same process.
   - if B: If approval or rollback changed, I will include the new gate and who can approve it.

No plan. No draft. Questions only.
