# Review Spec — Reference

## Canonical Spec Sections

Aligned to `templates/spec.template.md`.

| Section | Purpose | Always required? |
|---|---|---|
| **Purpose** | 1–2 sentence problem + why now | Yes |
| **Background & Context** | Existing system, prior decisions, gotchas the agent needs | Strongly recommended |
| **Requirements → Must Have** | Checklist of what ships in this round | Yes |
| **Requirements → Should Have** | Nice-to-have, deferrable | When applicable |
| **Requirements → Out of Scope** | Things explicitly *not* being done | When applicable |
| **Acceptance Criteria** | Testable Given/When/Then statements | Yes |
| **Constraints & Assumptions** | Tech constraints + assumed truths | When applicable |
| **Open Questions** | Unresolved items with owner + resolution status | Strongly recommended |
| **Reference Material** | Links to code, ADRs, prior specs, external docs | When applicable |

If `{{CONVENTIONS_DOC}}` defines additional required sections, treat those as part of this list.

---

## Project Conventions

This skill does **not** embed project-specific conventions. The model is expected to read `{{CONVENTIONS_DOC}}` directly and cross-reference every rule there against the spec under review.

Common categories of rules a conventions doc covers (use these as prompts when reading `{{CONVENTIONS_DOC}}`):

- Module / file layout
- Naming rules (singular vs plural, case style)
- Required guard / middleware / interceptor stacks
- Validation approach
- Response envelope conventions
- Multi-tenancy / row-level isolation
- Error-handling conventions (which typed exception when)
- Environment variable handling
- Test conventions

Flag any spec instruction that conflicts with a rule in `{{CONVENTIONS_DOC}}`, or omits a rule the spec ought to address.

---

## Edge-Case Checklist

Run this against every spec. Flag anything not addressed:

- [ ] **Requirements granularity** — each Must Have bullet should be one shippable thing, not three things welded together
- [ ] **AC testability** — every Acceptance Criterion should be measurable; prefer Given/When/Then form
- [ ] **Should Have deferral criterion** — if "Should Have" items exist, is the rule for deferring them clear?
- [ ] **Out of Scope vs Must Have** — does anything in Out of Scope contradict a Must Have?
- [ ] **Authentication / authorization** — does the spec specify who can perform each behavior?
- [ ] **Multi-tenancy / isolation** — if your project enforces tenant or world-scoped isolation, does every data interaction respect it?
- [ ] **Soft delete vs. hard delete** — spec should be explicit when delete-style behavior is described
- [ ] **Cascading deletes / orphan prevention** — note cascade behavior on parent-child relationships
- [ ] **Streaming / SSE error paths** — what happens when an upstream errors mid-stream?
- [ ] **Status-machine invalid transitions** — what happens when an invalid transition is attempted?
- [ ] **Mid-flow failure** — for multi-step writes, what is the recovery path if step 2 fails?
- [ ] **Pagination / large result sets** — any behavior returning a list should specify pagination or explicitly opt out
- [ ] **Idempotency** — repeat-call behavior should be specified for any mutating action
- [ ] **Concurrency** — race conditions on unique constraints, double-submit, etc.
- [ ] **Sensitive fields** — does the spec leak any field that should never be returned (e.g. password hashes, tokens)?
- [ ] **Open Questions** — flag any unresolved Open Question that would block planning or an AC
