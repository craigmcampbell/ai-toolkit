---
description: Create a plan doc from a spec (pass spec path as argument). The plan is the single source of truth for task progress.
subtask: true
---

<!--
SETUP — replace these tokens before using:
  {{SPEC_DIR}}         e.g. docs/specs/
  {{PLAN_DIR}}         e.g. docs/specs/   (OpenCode default: co-located with spec)
  {{PLAN_NAMING}}      e.g. <name>.plan.md
  {{CONVENTIONS_DOC}}  e.g. AGENTS.md
  {{SRC_ROOT}}         e.g. src/
-->

Read the spec file at $ARGUMENTS. Generate a ready-to-execute plan file from it. **Do not implement product code in this step** unless the spec explicitly asks for it — focus on the plan document.

**Resolve the target:**
- A full file path → use directly
- A bare name or step number → look in `{{SPEC_DIR}}` for a matching file; if multiple match, ask
- Empty → ask which spec to plan

**Steps:**

1. Read the spec in full. Read `{{CONVENTIONS_DOC}}` — every applicable rule must show up in the checklist. Scan `{{SRC_ROOT}}` to see which modules already exist.

2. Derive the plan file path: `{{PLAN_DIR}}/{{PLAN_NAMING}}`
   - Default convention: if the spec is `docs/specs/<name>.md`, the plan is `docs/specs/<name>.plan.md` (same `<name>`, add `.plan` before `.md`).
   - Adjust path / naming if `{{CONVENTIONS_DOC}}` specifies different layout.
   - If the plan file already exists, ask: overwrite or append?

3. Use the template at `templates/spec.template.md` or `docs/specs/spec-template.md` if it exists in the repo as a *spec* shape reference; for the *plan* shape use the template at the end of this file.

4. Populate **every section** from the spec — no placeholder text left behind:
   - **Progress** (task checklist): expand each **Must Have** requirement (and Should Have items the user has confirmed for this round) into granular sub-tasks. Out-of-scope items do not appear. Initialize every task **unchecked**.
   - For every checklist item, embed the relevant rule from `{{CONVENTIONS_DOC}}` inline (required guards, validation, isolation, response convention, etc.).
   - **Acceptance Criteria**: copy each AC from the spec verbatim as a checkbox.
   - **Constraints & Assumptions**: copy from the spec so the implementer doesn't have to flip back.
   - **Open Questions**: copy the spec's Open Questions, plus any new ambiguities spotted while reading.
   - **Design Decisions**: leave the table body empty (filled during implementation).
   - Add a **dated session entry for today** to the Session Log summarizing decisions made while drafting the plan.
   - **Do NOT add a unit test task** unless the user explicitly asked, or `{{CONVENTIONS_DOC}}` requires tests.

5. Announce in chat: `Plan created at <path>`. Tell the user to run `/continue-plan` to begin implementation.

**Hard stop.** Do not implement any tasks. The plan file is the only output.

---

## Plan File Template

```markdown
# Plan: <Feature Name>

> **Spec:** [<relative path to spec>](<relative path to spec>)
> **Created:** YYYY-MM-DD
> **Status:** `IN PROGRESS`

---

## Purpose (from spec)

<1–2 sentence copy from spec>

## Constraints & Assumptions (from spec)

- ...

---

## Progress

> Unit tests are not generated unless explicitly requested.

### Setup
- [ ] Install packages: `<package manager> add <list>`  *(omit if none)*

### Schema & DTOs
- [ ] <schema item> — types, validation, required/optional

### Module / Wiring
- [ ] <module registration item>

### Controller / Routes
- [ ] <route> — <method + path> → <handler> → <response convention from {{CONVENTIONS_DOC}}>

### Service / Business Logic
- [ ] <method signature> — <one-line behavior>
  - [ ] <data-access detail, including any tenant / isolation rule from {{CONVENTIONS_DOC}}>
  - [ ] <error handling: which typed exception is thrown when>

### Environment Variables  *(omit if none)*
- [ ] Add `VAR_NAME=example  # description` to `.env.example`
- [ ] Add validated accessor per `{{CONVENTIONS_DOC}}`

### Acceptance Criteria
- [ ] AC-1: (copy verbatim from spec)
- [ ] AC-2: ...

---

## Design Decisions

| Decision | Chosen Approach | Rationale |
|----------|----------------|-----------|
| | | |

---

## Open Questions

| #   | Question | Owner | Resolved? |
| --- | -------- | ----- | --------- |
| 1   |          |       | No        |

---

## Session Log

> Append-only. Never remove or rewrite earlier entries.

### YYYY-MM-DD
- Plan drafted from spec.
- <other decisions made while drafting>
```
