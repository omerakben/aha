# phase: debrief

Apply `skills/debrief/SKILL.md` rules.
Input: session.handoff_contract and return_packet. Output: debrief with proposed rules.
Write: session.debrief + memory proposed_rules. Set status: debriefed.
Consume return_packet.
If no return_packet was provided, ask the user for the same fields before diffing. Do not fail the debrief for a missing packet.
