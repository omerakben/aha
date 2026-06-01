# Reference: AHA handoff packet sketch

Example shape only. Not a live run. For reviewers checking phase 5 output.

## TLDR for the human

We are defining an agent that triages failed webhook deliveries and suggests retries for on-call engineers. Done when the agent prompt runs cold in a new chat and produces a ranked incident list with retry recommendations.

## Scope

- In scope: classify failure type, suggest safe retry, output markdown table for Slack
- Out of scope: auto-execute retries, prod credentials, changing webhook URLs

## Context engineering

Paste: sample webhook error JSON (3 examples), retry policy doc excerpt. Omit: full chat history, unrelated repos. Keep under ~2k tokens input.

## Agent prompt

(Standalone prompt from optimize-prompt phase — max 400 words.)

## Inputs checklist

- Sample error payloads
- Retry policy excerpt
- [SPECIFY: on-call runbook link]

## How to run this (novice)

1. Open Cursor or Claude, new chat.
2. Paste the Agent prompt section verbatim.
3. Attach or paste each Inputs checklist item.
4. Expect: markdown table, max 10 rows, severity column, no automatic API calls.

After the run, use `/debrief` with this packet and what actually happened to capture gaps before closing the ticket.

## Risks and open threads

- Agent may hallucinate retry limits — [SPECIFY: policy owner] to confirm caps
- PII in webhook payloads — redact before paste

## Suggested next steps

- Implement triage script in a new chat using the Agent prompt section
- Confirm retry policy with [SPECIFY: owner] before any staging test
