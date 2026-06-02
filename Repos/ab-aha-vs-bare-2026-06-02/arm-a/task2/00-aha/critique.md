# Critique (premortem)

Input reviewed: aligned_brief from ledger.md

---

## What this gets right

1. Persistence scope is exact: "Serialize both task text AND done-status to localStorage; restore exactly on reload" — no ambiguity about what is and is not saved.
2. The no-CDN / offline constraint is explicit: "The file must work fully offline" eliminates a class of agent decisions (pulling a CSS reset from a CDN) that would silently break the deliverable in air-gapped or file:// contexts.
3. The UUID-per-task decision is named: relying on array index for delete/toggle is a well-known bug source, and naming the UUID approach preempts it.

---

## Where this fails

### 1. Empty-input guard is unresolved
The brief lists empty-string submission as an "Unknown" but does not prescribe behavior. An agent building the app will make an arbitrary choice — silently block, show an alert, show inline text, or allow blank tasks. Each produces different UX. Fix: add a concrete rule to the brief: "Block submission if the trimmed input is empty; do not show an alert; simply do nothing (the button and Enter key both no-op)." Severity: H

### 2. Enter-key submission is flagged as "not stated" but left open
The brief notes the convention but does not commit to it. An agent that omits Enter-key support will produce a form-only app that feels broken to every user who types and presses Enter. Fix: add to the brief: "Pressing Enter in the input field submits the task, identical to clicking the Add button." Severity: H

### 3. Completed-task visual state is named but not specified
"Clear visual states for active vs completed" (answer 3) is stated but no concrete rule is given — an agent could use strikethrough, a checkbox fill, opacity reduction, or color change, producing wildly inconsistent outputs across runs. Fix: add to the brief: "Completed tasks display with a strikethrough on the task text and reduced opacity (0.5). The checkbox or toggle control is visually checked." Severity: M

---

## The single change with the highest leverage

Closing the two H-severity gaps (empty input and Enter-key) in the same sentence tightens the input contract to a single rule: "The input field rejects blank submissions (trimmed) silently and submits on Enter or Add-button click." That one sentence eliminates two separate agent decision points that would otherwise produce different behavior on every build run. Neither fix requires invented facts — both are standard web UX conventions that the human answers implicitly endorsed by saying "polished."

---

## H-fix merges into brief_v2

The following changes are merged into brief_v2:

- **H1 merged:** Block empty/whitespace-only input silently; no alert; Enter and Add button both no-op on blank input.
- **H2 merged:** Enter key in the input field submits the task, same as the Add button.
- **M note retained for optimize phase:** Completed tasks show strikethrough text + 0.5 opacity; checkbox/toggle is visually checked.
