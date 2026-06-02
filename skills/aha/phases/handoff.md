# phase: handoff

Emit human packet + handoff_contract.
Input: optimized prompt and eval rubric. Output: human packet + handoff_contract.
Write: session.handoff_contract. Set status: handed_off.
Embed the mandatory return_packet block (see Milestone 4). Emit AHA delta line.

Append verbatim to the end of every generated agent prompt:

---
When you finish, your final message MUST include this block, filled in:

```yaml
return_packet:
  status: complete | partial | conflicting
  summary: <one line>
  files_changed: []
  commands_run: []
  acceptance_check_results: []   # per acceptance check: pass | fail | unknown + where to verify
  evidence: <link/path/log>
  blockers: []
  recommended_memory_updates: []
```
---
