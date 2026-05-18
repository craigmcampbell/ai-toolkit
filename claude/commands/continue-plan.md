Resume implementation from an in-progress plan file. Execute the next unchecked task, tick it complete, then stop and report.

<!--
SETUP — replace these tokens before using:
  {{PLAN_DIR}}         e.g. docs/plans/
  {{CONVENTIONS_DOC}}  e.g. CLAUDE.md
-->

**Target plan:** $ARGUMENTS

Resolve the target using this order:
- A full file path → use directly
- A bare name or step number → look in `{{PLAN_DIR}}` for a matching file; if multiple match, ask
- Empty → use the currently open file, or the most recently modified `.md` in `{{PLAN_DIR}}`; if multiple candidates and none is obvious, list them and ask

**Steps:**

1. Read the plan file in full. Note the Status line, Design Decisions, and Open Questions — these are your context. If Status is `DONE`, tell the user and stop.

2. Find the first unchecked `- [ ]` item at any nesting level. If it has unchecked children, start with the first unchecked child.

3. If an Open Question blocks the current task, surface it to the user and ask before proceeding. Do not guess.

4. Read the linked spec file (in the plan header) if needed for clarification. Re-read `{{CONVENTIONS_DOC}}` if a rule is relevant to this task and you are not certain of the exact requirement.

5. Implement the task following every applicable rule in `{{CONVENTIONS_DOC}}`. Do not add unit tests unless the user has explicitly asked or `{{CONVENTIONS_DOC}}` requires them.

6. Mark complete in the plan file: `- [ ]` → `- [x]` for the task and any sub-tasks completed as part of it.

7. If you made a non-obvious architectural choice, add a row to the Design Decisions table in the plan.

8. If you discovered a gotcha or cross-module dependency, add it to the Notes section.

9. Report in chat:
```
✅ Done: <task description>
Files written: <list>

Next: <description of next unchecked item>
Run /continue-plan to proceed.
```

**Stop after one logical task group.** Do not chain into the next task without the user running `/continue-plan` again. A "task group" is one parent checkbox and all its children — do not cross section boundaries in a single run.
