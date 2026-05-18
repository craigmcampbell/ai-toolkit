---
name: create-unit-tests
description: Generate unit tests for the current file. Use when the user invokes /create-unit-tests, asks to create tests for the current file, or wants to add a .spec.ts file for an open NestJS service, controller, or module.
---

# Create Unit Tests

Generate Jest unit tests for the currently focused/open file. Invoke with `/create-unit-tests` or by asking "create unit tests for this file".

> **Scope:** this skill is opinionated for **NestJS + Jest**. If your stack differs, adapt the patterns in [reference.md](reference.md) accordingly.

<!--
SETUP — replace these tokens before using:
  {{SRC_ROOT}}         e.g. src/
  {{CONVENTIONS_DOC}}  e.g. CLAUDE.md
-->

## Instructions

**If Context7 is configured** for this project (a `context7_*` tool is in the available tool list), use it sparingly for version-current Jest and NestJS testing docs. Skip otherwise.

1. **Identify the target file**: Use the file the user has open or focused. If none specified, ask which file to test.

2. **Check if spec already exists**: Look for `*.spec.ts` next to the source file. If it exists, offer to extend it; otherwise create new.

3. **Analyze the source**:
   - Extract constructor dependencies (injectables)
   - Identify public methods to test
   - Note external calls (ORM, HTTP client, config, etc.)

4. **Generate tests** following project conventions (see [reference.md](reference.md) and `{{CONVENTIONS_DOC}}`):
   - NestJS `Test.createTestingModule` with mocked providers
   - `jest.clearAllMocks()` in `beforeEach`
   - `describe` for class, nested `describe` for each method
   - Test happy path, edge cases, error paths
   - Use the import path style from `{{CONVENTIONS_DOC}}` (typically `{{SRC_ROOT}}` prefix or a TypeScript path alias)

5. **Write the spec file** next to the source (e.g. `foo.service.ts` → `foo.service.spec.ts`).

6. **Run tests**: invoke the project's test runner (e.g. `pnpm test -- <path-to-spec>`) and fix any failures before finishing. Check `{{CONVENTIONS_DOC}}` or `package.json` for the exact command.

## Quick Reference

| Dependency       | Mock pattern                                                                       |
| ---------------- | ---------------------------------------------------------------------------------- |
| ORM service      | `{ provide: OrmService, useValue: { model: { method: jest.fn() } } }`              |
| Config service   | `{ provide: AppConfig, useValue: { get: jest.fn((k) => ...) } }`                   |
| HTTP client      | `jest.mock('<lib>')` at top, cast as `jest.Mocked<typeof <lib>>`                   |
| Other services   | `{ provide: XService, useValue: { method: jest.fn() } }`                           |

## Output

Create or update the spec file. Run the test command and fix any failures before finishing.
