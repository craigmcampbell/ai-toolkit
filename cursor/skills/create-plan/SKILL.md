---
name: create-plan
description: Generate a structured implementation plan file from a requirements spec. Use when the user invokes /create-plan, says "create a plan for this spec", "plan this step", "plan spec NN", or "build a plan from the spec" while a requirements file is open or named.
---

# Create Plan

Generate a ready-to-execute implementation plan file from a requirements spec. The plan file is the single source of truth for task progress and design decisions throughout implementation.

<!--
SETUP — replace these tokens before using:
  {{SPEC_DIR}}         e.g. docs/specs/
  {{PLAN_DIR}}         e.g. docs/plans/
  {{PLAN_NAMING}}      e.g. <NN>-<kebab-name>.md   (or <name>.plan.md)
  {{CONVENTIONS_DOC}}  e.g. CLAUDE.md
  {{SRC_ROOT}}         e.g. src/
-->

## Instructions

1. **Resolve the target spec and destination.**
   - A full file path → use directly; derive plan destination from the same subtree.
   - A bare name or step number → look in `{{SPEC_DIR}}` for a matching file; if multiple match, ask.
   - No argument → use the file the user has open; if still ambiguous, ask.
   - If your project organizes specs into subtrees (e.g. `docs/api/requirements/` and `docs/ui/requirements/`), the plan goes into the matching subtree of `{{PLAN_DIR}}`.

2. **Determine the plan file path.**
   - Pattern: `{{PLAN_DIR}}/{{PLAN_NAMING}}`
   - Follow any naming rules in `{{CONVENTIONS_DOC}}` (singular vs plural, case style).
   - Create the plan directory if it does not exist.
   - If the plan file already exists, ask: **overwrite** or **append new sections**?

3. **Read inputs.**
   - Read the spec file in full.
   - Read [reference.md](reference.md) — contains the plan template.
   - Read `{{CONVENTIONS_DOC}}` in full — every applicable rule must show up in the checklist.
   - Scan `{{SRC_ROOT}}` to see which modules already exist.

4. **Write the plan file.**
   - Use the template from `reference.md` exactly.
   - Populate **every section** from the spec — do not leave placeholder text.
   - Task Checklist: expand each **Must Have** requirement (and any Should Have the user confirmed for this round) into granular sub-tasks. Out-of-scope items do not appear.
   - For every checklist item, embed the relevant rule from `{{CONVENTIONS_DOC}}` inline (required guards, validation, isolation, response convention, etc.) so the implementer cannot miss it.
   - Acceptance Criteria: copy each AC from the spec verbatim as a separate checkbox.
   - Constraints & Assumptions: copy from the spec so the implementer doesn't have to flip back.
   - Open Questions: copy the spec's Open Questions table, plus any new ambiguities you notice while reading. Do not resolve them — leave them as questions for the developer.
   - Design Decisions: leave the table body empty — it is filled in during implementation.
   - Do **not** add a unit test task unless the user has explicitly asked for tests or `{{CONVENTIONS_DOC}}` requires them.

5. **Announce in chat:** `Plan created at <path>`

## Quality Bar

Before finishing, verify:
- Every Must Have requirement maps to at least one checklist item
- Every Acceptance Criterion is copied verbatim as a checkbox
- Every rule in `{{CONVENTIONS_DOC}}` that applies to this spec is reflected somewhere in the checklist
- No placeholder text remains (no angle-bracket or `{{double-brace}}` tokens in the populated plan)
- The spec link in the plan header resolves correctly relative to the plans directory

## Hard Stop

**Do not implement any tasks.** Writing the plan file is the sole output of this skill. End your response after the announcement. Tell the user to run `/continue-plan` to begin implementation one task group at a time.
