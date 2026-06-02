# phase: align

Apply `skills/align-me/SKILL.md` rules (alignment ledger).
Input: session.task.task_v0 and session.questions[].answer. Output: alignment ledger.
Write: session.ledger, session.task.aligned_brief. Set status: aligning.
If blocked, write + STOP.
