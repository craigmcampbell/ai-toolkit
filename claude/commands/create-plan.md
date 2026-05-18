Generate a structured implementation plan file from a requirements spec. The plan is the single source of truth for task progress and design decisions.

<!--
SETUP — replace these tokens before using:
  {{SPEC_DIR}}         e.g. docs/specs/
  {{PLAN_DIR}}         e.g. docs/plans/
  {{PLAN_NAMING}}      e.g. <NN>-<kebab-name>.md   (or <name>.plan.md)
  {{CONVENTIONS_DOC}}  e.g. CLAUDE.md
  {{SRC_ROOT}}         e.g. src/
-->

**Target spec:** $ARGUMENTS

Resolve the target using this order:
- A full file path → use directly
- A bare name or step number → look in `{{SPEC_DIR}}` for a matching file; if multiple match, ask
- Empty → use the currently open file; if still ambiguous, ask

(If your project organizes specs into subtrees, extend the resolver. The plan goes into the matching subtree of `{{PLAN_DIR}}`.)

**Steps:**

1. Read the spec and `{{CONVENTIONS_DOC}}`. Scan `{{SRC_ROOT}}` to see which modules already exist.

2. Derive the plan file path: `{{PLAN_DIR}}/{{PLAN_NAMING}}`
   - Follow any naming rules in `{{CONVENTIONS_DOC}}` (e.g. singular vs plural, case style).
   - Create the plan directory if it does not exist.
   - If the file already exists, ask: overwrite or append?

3. Write the plan file using the template below. Populate every section from the spec — no placeholder text left behind:
   - **Task Checklist**: expand each **Must Have** requirement (and any **Should Have** that the user has confirmed is in this round) into granular sub-tasks. Out-of-scope items do not appear in the checklist.
   - **Acceptance Criteria**: copy each AC from the spec verbatim as a checkbox.
   - **Open Questions**: copy unresolved Open Questions from the spec, plus any new ambiguities spotted while reading.
   - **Constraints & Assumptions**: copy from the spec so the implementer doesn't have to flip back.
   - **Design Decisions**: leave the table body empty (filled during implementation).
   - For every checklist item, embed the relevant rule from `{{CONVENTIONS_DOC}}` inline (e.g. required guard stack, required validation pattern, required response shape, tenancy / isolation rules) so the implementer cannot miss it.
   - **Do NOT add a unit test task** unless the user explicitly asked for tests, or `{{CONVENTIONS_DOC}}` requires them.

4. Announce in chat: `Plan created at <path>`

**Quality check before finishing:**
- Every Must Have requirement maps to at least one checklist item ✓
- Every Acceptance Criterion is copied verbatim as a checkbox ✓
- No `<angle-bracket>` or `{{double-brace}}` placeholders remain in the populated plan ✓
- The relative link to the spec resolves correctly from the plans directory ✓
- Every relevant rule from `{{CONVENTIONS_DOC}}` is reflected somewhere in the checklist ✓

**STOP. Do not implement any tasks.** The plan file is the only output of this command. Tell the user to run `/continue-plan` to begin implementation one task at a time.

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

## Task Checklist

> Unit tests are not generated unless explicitly requested.

### Setup
- [ ] Install packages: `<package manager> add <list>`  *(omit if none)*
- [ ] Create `{{SRC_ROOT}}<domain>/` directory  *(adjust to your layout)*

### Schema & DTOs
- [ ] <schema item> — types, validation, required/optional

### Module / Wiring
- [ ] <module registration item>

### Controller / Routes
- [ ] <route> — <method + path> → <handler> → <response convention from {{CONVENTIONS_DOC}}>

### Service / Business Logic
- [ ] <method signature> — <one-line behavior>
  - [ ] <data-access detail, including any required isolation / guard rules from {{CONVENTIONS_DOC}}>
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

## Notes

<!-- Gotchas, cross-module dependencies, or anything discovered during implementation -->
```
