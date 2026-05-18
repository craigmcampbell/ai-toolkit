# Create Plan — Reference

## Naming Rules

Derive the plan filename from the spec title. Follow any case / pluralization rules in `{{CONVENTIONS_DOC}}` (common patterns: singular kebab-case, lowercase, hyphenated).

A common generic pattern when no convention is specified:

| Spec title | Domain name | Plan filename |
|---|---|---|
| Users | `user` | `<NN>-user.md` or `user.plan.md` |
| Auth Sessions | `auth-session` | `<NN>-auth-session.md` or `auth-session.plan.md` |
| Webhook Delivery | `webhook` | `<NN>-webhook.md` or `webhook.plan.md` |

If a spec introduces multiple closely-related domains, create one plan section per domain module.

---

## Conventions

This skill does **not** embed project-specific conventions. The model is expected to read `{{CONVENTIONS_DOC}}` directly and reflect every applicable rule in the generated plan's checklist.

Typical rule categories to look for in `{{CONVENTIONS_DOC}}`:

- Module / file layout (where schemas, controllers, services, modules live)
- Required guard / middleware / interceptor stacks on every protected endpoint
- Validation approach (e.g. Zod schema co-located with module, class-validator, etc.)
- Response envelope convention
- Multi-tenancy / row-level isolation rules
- `select` vs raw model returns from the ORM
- Sensitive fields that must never be returned
- Error-handling conventions — which typed exception when
- Environment variable handling (where new vars are documented and validated)
- Test conventions

When generating the plan, **inline the relevant rule next to the checklist item** rather than hand-waving "follow conventions". For example:

- `[ ] POST /v1/<resource> — create → service.create(dto) → wrap in {{CONVENTIONS_DOC}}'s required response envelope`
- `[ ] service.findOne(id) — ORM query with tenant ID in where clause (per {{CONVENTIONS_DOC}})`

---

## Unit Tests

Do **not** add a unit test task to the checklist unless either:
- the user has explicitly asked for tests in this session, or
- `{{CONVENTIONS_DOC}}` requires tests for every change.

If `{{CONVENTIONS_DOC}}` is silent on tests, default to **no tests**.

---

## Plan File Template

Use this template exactly. Populate every section — do not leave angle-bracket or double-brace placeholders.

The spec link uses a path relative to the plan file (e.g. plan at `{{PLAN_DIR}}/03-feature.md` → spec link `../specs/03-feature.md`).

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
- [ ] DTO type definitions

### Module / Wiring
- [ ] Declare controller and service in module
- [ ] Import any required dependencies (e.g. ORM module)
- [ ] Register module in app composition root

### Controller / Routes
- [ ] <route> — <method + path> → <handler> → <response convention from {{CONVENTIONS_DOC}}>
- [ ] Apply required guard stack from {{CONVENTIONS_DOC}}
- [ ] Apply required exception/error filter from {{CONVENTIONS_DOC}}

### Service / Business Logic
- [ ] <method signature> — <one-line behavior>
  - [ ] Data access detail (including any tenant / isolation requirement from {{CONVENTIONS_DOC}})
  - [ ] Field selection — return only the fields the response shape needs
  - [ ] Error handling — which typed exception is thrown when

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
