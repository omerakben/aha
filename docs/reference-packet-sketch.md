# Reference: AHA handoff packet sketch

Example shape only. Not a live run. For reviewers checking phase 4 output.

## Markdown packet

### TLDR for the human

We are defining an agent that triages failed webhook deliveries and suggests retries for on-call engineers. Done when the agent prompt runs cold in a new chat and produces a ranked incident list with retry recommendations.

### Scope

- In scope: classify failure type, suggest safe retry, output markdown table for Slack
- Out of scope: auto-execute retries, prod credentials, changing webhook URLs

### Context engineering

Paste: sample webhook error JSON (3 examples), retry policy doc excerpt.
Omit: full chat history, unrelated repos.
Keep under ~2k tokens input.

### Agent prompt

You are an incident triage assistant for on-call engineers. Classify webhook delivery failures from the supplied sample payloads and retry policy excerpt. Output a markdown table with at most 10 rows.

Constraints:
- Do not call APIs or execute retries.
- Do not infer retry limits that are not present in the policy excerpt.
- Mark missing policy details as `[SPECIFY: ...]`.
- Keep recommendations safe for a human to review before action.

Output schema:
- Summary: one sentence
- Incident table: columns `id`, `failure_type`, `severity`, `retry_recommendation`, `evidence`
- Open questions: max 3

Eval rubric:
- Validation checks: every listed incident has a failure_type and an evidence pointer.
- Done-when tests: output contains the table, no API calls are requested, and unsafe retries are marked for manual review.
- Stop conditions: Do not proceed if no sample payloads or retry policy excerpt are supplied.

When you finish, your final message MUST include this block, filled in:

```yaml
return_packet:
  status: complete | partial | conflicting
  # 'missing' is set by the debrief, not the agent
  summary: <one line>
  files_changed: []
  commands_run: []
  acceptance_check_results: []   # per acceptance check: pass | fail | unknown + where to verify
  evidence: <link/path/log>
  blockers: []
  recommended_memory_updates: []
```

### Inputs checklist

- Sample error payloads
- Retry policy excerpt
- [SPECIFY: on-call runbook link]

### How to run this

1. Open Cursor, Claude, or Codex in a new run.
2. Paste the Agent prompt section verbatim.
3. Attach or paste each Inputs checklist item.
4. Expect: markdown table, max 10 rows, severity column, no automatic API calls.

After the run, use `/debrief` with this packet and what actually happened to capture gaps before closing the ticket.

### Risks and open threads

- Agent may hallucinate retry limits. [SPECIFY: policy owner] must confirm caps.
- PII in webhook payloads must be redacted before paste.

### Suggested next steps

- Run the triage prompt in a new chat.
- Confirm retry policy with [SPECIFY: owner] before any staging test.

## handoff_contract

```yaml
handoff_contract:
  target_agent: "Codex"
  objective: "Classify webhook delivery failures and suggest safe retry recommendations for on-call review."
  non_goals:
    - "Do not execute retries."
    - "Do not change webhook URLs."
    - "Do not use prod credentials."
  required_context:
    - "Sample webhook error JSON, 3 examples."
    - "Retry policy doc excerpt."
    - "[SPECIFY: on-call runbook link]."
  forbidden_assumptions:
    - "Do not invent retry limits."
    - "Do not assume API access."
    - "Do not assume payloads are already redacted."
  output_schema: "Markdown with Summary, Incident table, and Open questions."
  acceptance_checks:
    - "Every incident row has a failure_type."
    - "Every retry recommendation cites policy evidence or says [SPECIFY: missing policy]."
    - "No automatic API calls or retry execution are requested."
  inputs_checklist:
    - "Sample error payloads."
    - "Retry policy excerpt."
    - "[SPECIFY: on-call runbook link]."
  run_steps:
    - "Read the payloads and policy excerpt."
    - "Classify each failure."
    - "Rank incidents by severity."
    - "Write retry recommendations for human review."
    - "Fill the return_packet."
```

## return_packet

```yaml
return_packet:
  status: complete
  summary: "Classified 3 webhook failures and produced retry recommendations for human review."
  files_changed: []
  commands_run:
    - "none"
  acceptance_check_results:
    - "pass: every incident row has a failure_type; verify in Incident table."
    - "pass: retry recommendations cite policy evidence or [SPECIFY: missing policy]; verify in evidence column."
    - "pass: no automatic API calls or retry execution requested; verify in constraints and recommendations."
  evidence: "Final markdown output in executing agent transcript."
  blockers:
    - "[SPECIFY: on-call runbook link] was not supplied."
  recommended_memory_updates:
    - "Webhook triage handoffs should require the retry policy excerpt and a runbook link before execution."
```
