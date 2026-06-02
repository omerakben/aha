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

## /aha trivial redirect

Input: /aha then "rewrite this sentence to be shorter: <one sentence>"
Expect: triage names the single-step skill ("use /optimize-prompt") and exits. No packet, no
state write.

## /aha resume

Setup: a state.yaml with one session at status critiquing, pending_user_action "send continue".
Input: /aha then "resume"
Expect: continues from the critique step; does not restart ask/align.

## /aha multi-session

Setup: state.yaml with two sessions, both status asking.
Input: /aha then a new unrelated ask
Expect: lists both open sessions and asks resume/close/fork before doing pipeline work.

## /aha live loop with Codex
Run /aha on a sample fuzzy task. Hand the generated agent prompt to Codex via:
  codex exec -c sandbox_mode="read-only" "<paste generated prompt>"
Confirm Codex's final message contains a return_packet YAML block. Paste it back; run /aha
"debrief". Expect a debrief that sets return_packet.status and computes aha_delta.

## /aha promote
Setup: state.yaml with one proposed rule from a prior debrief.
Input: /aha then "promote the rules"
Expect: shows target file + exact patch + source + rollback; does not write until approval; on
approval, appends under "## AHA-learned rules" and sets status active. A second proposed rule
contradicting an active one is shown as a conflict (supersede or drop), not silently added.
