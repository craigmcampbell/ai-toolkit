---
description: Resume implementation from an in-progress plan file. Execute the next unchecked task, tick it, stop and report.
subtask: true
---

<!--
SETUP — replace these tokens before using:
  {{PLAN_DIR}}         e.g. docs/specs/   (where *.plan.md files live)
  {{CONVENTIONS_DOC}}  e.g. AGENTS.md
-->

Resume implementation from the plan at $ARGUMENTS. Open `{{CONVENTIONS_DOC}}` and treat it as binding for commands, module wiring, and conventions.

**Resolve the target:**
- A full file path → use directly
- A bare name → look in `{{PLAN_DIR}}` for a matching `*.plan.md` file; if multiple match, ask
- Empty → use the most recently modified `*.plan.md` in `{{PLAN_DIR}}`; if multiple candidates and none is obvious, list them and ask

**Steps:**

1. **Read the plan file in full.** Note the Status line, the Design Decisions table, the Session Log, and all Open Questions — these are your context. If Status is `DONE` (all boxes ticked), tell the user and stop.

2. **Identify the next task.**
   - Find the first unchecked `- [ ]` item in the **Progress** section at any nesting level.
   - If it has unchecked children, start with the first unchecked child.
   - Read the linked spec file (in the plan header) if you need clarification.

3. If an **Open Question** blocks the current task, surface it and ask before proceeding. Do not guess.

4. **Implement the task** following every applicable rule in `{{CONVENTIONS_DOC}}`. Re-read `{{CONVENTIONS_DOC}}` if a rule is relevant and you are not certain of the exact requirement. Keep changes scoped to what the plan requires. Do not add unit tests unless the user has explicitly asked or `{{CONVENTIONS_DOC}}` requires them.

5. **Run checks** the plan or `{{CONVENTIONS_DOC}}` calls for (e.g. `pnpm run prep` or the smallest subset that validates your edits). Fix failures you introduce.

6. **Update the plan file yourself** when you finish (or pause):
   - Change `- [ ]` → `- [x]` for the task and any sub-tasks completed.
   - If you made a non-obvious architectural choice, add a row to the **Design Decisions** table.
   - **Append** a new dated entry to the **Session Log** describing what changed. Append-only — never remove or rewrite earlier entries.
   - If you discovered a gotcha or cross-module dependency, add it to the Session Log entry.

7. **Report in chat:**
   ```
   ✅ Done: <task description>
   Files written: <list>

   Next task: <description of next unchecked item>
   Run /continue-plan to proceed.
   ```

**Stop after one logical task group.** Do not chain into the next task without the user running `/continue-plan` again. A "task group" is one parent checkbox and all its children — do not cross section boundaries in a single run.

## What counts as "one task"

- A single checkbox with no children = one task.
- A parent checkbox with children = complete all its children in one pass.
- Do **not** cross section boundaries in one pass (e.g. do not do Schema + Module in the same run).
