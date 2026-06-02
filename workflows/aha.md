# aha - single door alignment workflow

**When:** You need a handoff-worthy agent task clarified, contracted, and debriefable.  
**Time:** 15-25 minutes for a full run, plus user answer waits.  
**Stop when:** The handoff packet and `handoff_contract` are complete, state validates, and the run ends with `AHA delta:`.

## Prerequisites

Install the kit. Either add it as a Claude Code plugin:

```
/plugin marketplace add omerakben/aha
/plugin install aha@aha
```

Or copy the folder and run the installer:

```bash
cd /path/to/aha
chmod +x install.sh
./install.sh
```

## Start

```
/aha

Task: <your fuzzy agentic ask>
```

`/aha` checks `.aha/state.yaml` first. If state exists, it loads active rules, open threads, reusable patterns, and the current revision. If state is missing, it can run stateless and offer to create `.aha/state.yaml` at the end.

## Modes

- Redirect: for a quick single-step need, `/aha` names the right standalone skill and exits.
- Full: ask, align, critique, optimize, handoff.
- High-risk: full mode plus approval gate, tool-risk section, and owed debrief. Use for destructive, production, money, auth, external, public, or tool-executing work.
- Learn: opt-in flag. Adds user-first-pass and recall prompts to a full run.

## Full cycle

### 1. Ask

Agent asks 3-5 typed questions with `type`, `why it matters`, `if A`, and `if B`. You answer. Before STOP, `/aha` writes `task.task_v0`, `questions`, `status: asking`, and `pending_user_action`.

### 2. Align

Agent returns the ledger: restate, decisions, assumptions with evidence and would-change-if, unknowns, confidence with basis, and status.

- `blocked-pending-answers`: answer the open inputs, then resume the align phase.
- `ready-to-execute`: `/aha` writes `task.aligned_brief` and continues.

### 3. Critique

Agent runs a premortem on the aligned brief. Review H-severity failures. Reply `continue` after the STOP gate. Before STOP, `/aha` writes critique output and `task.brief_v2`.

### 4. Optimize

Agent rewrites the brief as a standalone prompt with role, constraints, output schema, worked example, and eval rubric.

### 5. Handoff

Agent emits:

- Human packet under 800 words.
- `handoff_contract` YAML with objective, non-goals, required context, stop conditions, run steps, and acceptance checks.
- Mandatory `return_packet` YAML block for the executing agent to fill in.
- `AHA delta: <what changed>`.

## Write-before-STOP rule

Every STOP writes first. State must include current status, `pending_user_action`, `last_touched_at`, and the artifact needed to resume. An abandoned run should resume from the last honest gate, not from chat memory.

Every write bumps `state_revision`, re-reads `.aha/state.yaml`, and validates against `skills/aha/state-schema.md`. If the on-disk revision changed, `/aha` stops and asks for a merge decision instead of overwriting.

## Post-run debrief

After the executing agent finishes, paste the returned `return_packet` into `/aha` or run:

```
/aha debrief
```

The debrief sets return-packet status, compares acceptance checks against the contract, computes `aha_delta`, and proposes at most one rule by default. It does not edit `AGENTS.md` or `CLAUDE.md` without approval.

## Rule promotion

Run:

```
/aha promote the rules
```

`/aha` shows target file, exact patch, source debrief, and rollback line. It writes only after approval. Promoted rules land under `## AHA-learned rules`.

## Standalone quick checks

- `/ask-me`: only typed questions.
- `/align-me`: only the alignment ledger.
- `/critique-this`: only the premortem.
- `/optimize-prompt`: only the rewrite and eval rubric.
- `/debrief`: only the retro step.

## Do not

- Skip a STOP gate in a full run.
- Paste "see chat above" into the handoff packet.
- Let an executing agent omit the `return_packet`.
- Promote a rule without showing the exact patch and rollback.
- Treat `.aha/state.yaml` as a committed public artifact.
