# phase: ask

Apply `skills/ask-me/SKILL.md` rules (typed questions).
Input: session.task.raw. Output: 3-5 typed questions.
Write: session.task.task_v0, session.questions[]. Set status: asking.
STOP for answers. Write before stopping (pending_user_action: "answer questions").
