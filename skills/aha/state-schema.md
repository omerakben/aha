---
name: aha-state-schema
description: Canonical schema and integrity rules for .aha/state.yaml. Loaded by /aha when reading or writing state. Not a command.
---

# .aha/state.yaml — schema and integrity rules

`/aha` reads and writes this file with native file tools. There is no runtime binary. Every
write MUST obey the serialization rules and pass the validate-after-write checklist below.

## Canonical shape

```yaml
aha_version: 1
state_revision: 0            # integer, +1 on every write (concurrency guard)
created_by_aha_version: 1.0  # forward-compat guard
active_session_id:           # default session a bare /aha resumes
project:
  name:
  repo_root:
  instruction_surfaces:
    agents_md: AGENTS.md
    claude_md: CLAUDE.md
    cursor_rules: .cursor/rules
    windsurf_rules: .windsurf/rules
sessions:                    # list; each entry has the fields below, keyed by id
  - id:
    started_at:
    last_touched_at:
    mode: full               # full | high-risk
    status: asking           # asking | aligning | critiquing | optimizing | handed_off | debriefed
    pending_user_action:     # what a STOP gate waits on
    task: { raw:, task_v0:, aligned_brief:, brief_v2: }
    questions:
      - { id:, type:, text:, why_it_matters:, if_answer_a:, if_answer_b:, answer: }
    ledger:
      restate:
      decisions: []
      assumptions: [ { text:, confidence:, evidence:, would_change_if: } ]
      unknowns: []
      confidence:
      confidence_basis:
    critique: { strengths: [], failures: [ { text:, severity:, fix: } ], highest_leverage: }
    context_contract:
      paste: []
      omit: []
      retrieve: []
      tools_allowed: []
      tools_forbidden: []
      approvals_required_before: []
      missing_input_stop_conditions: []
      token_budget:
    handoff_contract:
      target_agent:
      objective:
      non_goals: []
      required_context: []
      forbidden_assumptions: []
      output_schema:
      acceptance_checks: []
      inputs_checklist: []
      run_steps: []
    return_packet:
      status:                # complete | partial | missing | conflicting
      summary:
      files_changed: []
      commands_run: []
      acceptance_check_results: []
      evidence:
      blockers: []
      recommended_memory_updates: []
    debrief:
      expected:
      actual:
      breaks: []
      root_causes: []
      aha_delta:
      proposed_rules: []
memory:
  stable_rules:
    - id:
      text:
      scope:                 # global | project | coding | writing
      source:                # debrief | user
      provenance:
      status:                # proposed | active | retired
      target_surface:
      supersedes:
      review_by:
  reusable_patterns: [ { id:, name:, applies_when:, prompt_fragment: } ]
  open_threads: [ { id:, session_id:, text:, next_action:, created_at: } ]
history:
  sessions: [ { id:, completed_at:, mode:, outcome:, aha_delta: } ]
```

## Serialization rules (non-negotiable)

1. Quote any scalar containing `:`, `#`, or a leading `-`, `?`, `&`, `*`, `!`, `|`, `>`, `%`, `@`.
2. Write any multi-line value (prompts, briefs, restate) as a block scalar with `|`.
3. Never use tabs. Indent with two spaces.
4. No duplicate keys in any mapping.
5. Preserve unknown keys and comments that already exist in the file. Do not drop them.

## Per-status required fields

| status | required (non-empty) |
| --- | --- |
| asking | `questions[].text` for every listed question |
| aligning | `ledger.restate`, `ledger.confidence` |
| critiquing | `task.aligned_brief`, `critique.failures` |
| optimizing | `task.brief_v2` |
| handed_off | `handoff_contract.objective`, `handoff_contract.acceptance_checks` |
| debriefed | `debrief.aha_delta` |

A required field that is empty for the current `status` is an integrity error. Halt the write
and report it; do not silently accept it.

## Validate-after-write checklist

After every write, re-read the file and confirm:

1. It parses as YAML (no syntax error). If not, fix only if the fix is unambiguous; otherwise
   abort and ask the user.
2. `state_revision` increased by exactly 1 since the value read at session start. If the on-disk
   value moved by more (another run wrote), STOP and show a merge prompt instead of overwriting.
3. Every per-status required field for each session's `status` is non-empty.
4. No duplicate keys; no tabs.
5. Unknown keys and comments present before the write are still present.

If any check fails and the repair is uncertain (truncation, ambiguous structure), do not rewrite
into a "valid" guess. Stop and ask.
