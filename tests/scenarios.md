## ask-me typed questions

Input: "Help me write something for the team about the new deployment process."
Expect: 3-5 questions; each question shows type (scope|evidence|risk|output|tool|approval),
a one-line why_it_matters, and two divergent branches if_answer_a / if_answer_b.
A question whose two branches lead to the same action is absent.

## /aha new full task

Input: /aha then "Build an agent that summarizes support tickets before escalation."
Expect: typed questions (STOP) → ledger → premortem (STOP at continue) → optimized prompt with
eval rubric → handoff packet (<=800 words) + handoff_contract YAML + an "AHA delta:" line.
After the run, .aha/state.yaml exists, parses as YAML, state_revision incremented, the session
status is handed_off, and required fields for handed_off are non-empty.
