---
description: Generate unit tests for the target file (pass file path as argument).
subtask: true
---

<!--
SETUP — replace these tokens before using:
  {{SRC_ROOT}}         e.g. src/
  {{CONVENTIONS_DOC}}  e.g. AGENTS.md

Scope: opinionated for NestJS + Jest. Adapt if your stack differs.
-->

Generate unit tests for the file at $ARGUMENTS.

**Resolve the target:**
- A full file path → use directly
- Empty → ask which file to test

**If Context7 is configured** for this project (a `context7_*` tool is in the available tool list), use it sparingly for version-current Jest and NestJS testing docs. Skip otherwise.

**Steps:**

1. **Check for an existing spec** next to the source (`<file>.spec.ts`). If it exists, offer to extend it; otherwise create new.

2. **Analyze the source:**
   - Constructor dependencies (injectables)
   - Public methods to test
   - External calls (ORM, HTTP client, config, etc.)

3. **Generate tests** following project conventions (`{{CONVENTIONS_DOC}}`):
   - NestJS `Test.createTestingModule` with mocked providers
   - `jest.clearAllMocks()` in `beforeEach`
   - `describe` for class, nested `describe` for each method
   - Happy path, edge cases, error paths
   - Use the import path style established in existing tests (typically `{{SRC_ROOT}}` prefix or a TypeScript path alias — match what `{{CONVENTIONS_DOC}}` says)

4. **Write the spec** next to the source (e.g. `foo.service.ts` → `foo.service.spec.ts`).

5. **Run the tests** with the project's test runner (check `package.json` or `{{CONVENTIONS_DOC}}` for the exact command — typically `pnpm test -- <path-to-spec>`). Fix any failures before finishing.

## Quick Reference

| Dependency       | Mock pattern                                                                       |
| ---------------- | ---------------------------------------------------------------------------------- |
| ORM service      | `{ provide: OrmService, useValue: { model: { method: jest.fn() } } }`              |
| Config service   | `{ provide: AppConfig, useValue: { get: jest.fn((k) => ...) } }`                   |
| HTTP client      | `jest.mock('<lib>')` at top, cast as `jest.Mocked<typeof <lib>>`                   |
| Other services   | `{ provide: XService, useValue: { method: jest.fn() } }`                           |

## Notes

- Top-level `describe` = class name, nested `describe` = method name, each `it` = one scenario.
- Always include `it('should be defined', ...)` for the service.
- For async errors: `expect(service.method()).rejects.toThrow(/regex/)`.
