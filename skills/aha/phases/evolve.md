# phase: evolve (rule promotion)

Promote `memory.stable_rules` entries with status proposed into a committed instruction surface.
Never auto-edit. For each candidate, before any write, show the user:

1. Target file (one of project.instruction_surfaces).
2. Exact patch: the lines to add under a "## AHA-learned rules" section.
3. Source: the session id and the break that produced the rule.
4. Rollback: the one-line instruction to remove it.

Anti-bloat, before writing:
- Scan existing active rules in the target surface for overlap or contradiction. A new rule that
  contradicts an active one must lose, or set `supersedes: <id>` (which retires the old one).
- Default to at most one promotion per debrief; more requires per-rule confirmation.
- Set `review_by` (a date) on every promoted rule.

Write only on explicit user approval. On approval: append under "## AHA-learned rules", set the
rule status to active, record target_surface, and retire any superseded rule.
