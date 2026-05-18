---
name: continue-plan
description: Resume implementation from an in-progress plan file. Use when the user invokes /continue-plan, says "continue the plan", "next task", "resume from the plan", or "what's next in the plan" while a plan file is open or named.
---

# Continue Plan

Resume implementation from a plan file by executing the next unchecked task, then ticking it complete. This skill is the payoff for the checkbox format — the model picks up mid-stream without the developer re-explaining context.

<!--
SETUP — replace these tokens before using:
  {{PLAN_DIR}}         e.g. docs/plans/
  {{CONVENTIONS_DOC}}  e.g. CLAUDE.md
-->

## Instructions

1. **Resolve the plan file.**
   - A full file path → use directly.
   - A bare name or step number → look in `{{PLAN_DIR}}` for a matching file; if multiple match, ask.
   - No argument → use the file the user has open, or the most recently modified `.md` in `{{PLAN_DIR}}`; if multiple candidates and none is obvious, list them and ask.

2. **Read the plan in full.**
   - Note the Status line, the Design Decisions table, and all Open Questions — these are your context.
   - If Status is `DONE` (all boxes ticked), tell the user and stop.

3. **Identify the next task.**
   - Find the first unchecked `- [ ]` item at any nesting level.
   - If it is a parent item with unchecked children, start with the first unchecked child.
   - Read the associated spec file (linked in the plan header) if you need clarification on what the task means.

4. **Implement the task** following every applicable rule in `{{CONVENTIONS_DOC}}`. Re-read `{{CONVENTIONS_DOC}}` if a rule is relevant and you are not certain of the exact requirement. Do **not** add unit tests unless the user has explicitly asked or `{{CONVENTIONS_DOC}}` requires them.

5. **Mark it complete** in the plan file: change `- [ ]` → `- [x]` for the task (and any sub-tasks you completed as part of it).

6. **Update Design Decisions** in the plan file if you made a non-obvious architectural choice during implementation — add a row with the decision, approach, and rationale.

7. **Report in chat:**
   ```
   ✅ Done: <task description>
   Files written: <list>

   Next task: <description of the next unchecked item>
   Run /continue-plan to proceed.
   ```

8. **Stop after completing one logical task group.** Do not chain into the next task without the user running `/continue-plan` again. This keeps the developer in control of pacing and lets them review each change before proceeding.

## What counts as "one task"

- A single checkbox with no children = one task.
- A parent checkbox with children = complete all its children in one pass (they are sub-steps of a single logical unit, e.g. writing a schema file covers all its field sub-tasks).
- Do **not** cross section boundaries in one pass (e.g. do not do Schema + Module in the same run).

## Notes

- If an Open Question is blocking the current task, do not guess — surface it to the user and ask before proceeding.
- If you discover something that should be noted (a gotcha, a cross-module dependency), add it to the Notes section of the plan file.
- If the task is already partially done (some sub-boxes ticked), pick up from the first unchecked sub-task within it.
