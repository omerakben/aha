# phase: ask

Apply `skills/ask-me/SKILL.md` rules (typed questions).
Input: session.task.raw. Output: 3-5 typed questions; high-risk also requires at least one risk question, one approval question, and one evidence question.
Write: session.task.task_v0, session.questions[]. Set status: asking.
STOP for answers. Write before stopping (pending_user_action: "answer questions").
