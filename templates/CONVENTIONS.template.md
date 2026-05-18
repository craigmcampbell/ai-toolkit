# Project Conventions

> Drop this file at the path your tooling expects (`CLAUDE.md`, `AGENTS.md`, or `docs/CONVENTIONS.md`).
> The spec / plan / build commands read this on every run. Be specific, declarative, and avoid prose where a rule will do.

---

## Stack

- **Language / runtime:** <e.g. TypeScript 5.x, Node 22>
- **Framework(s):** <e.g. NestJS 11, Next.js 15, Go 1.23>
- **Package manager:** <e.g. pnpm 9>
- **Test runner:** <e.g. Jest 30 / Vitest / Playwright>
- **Database / ORM:** <e.g. Postgres + Prisma>
- **Auth:** <e.g. Clerk / JWT via @nestjs/jwt / NextAuth>

---

## Module Layout

- Source root: `<src/ | apps/api/src/ | packages/api/src/>`
- One domain per directory: `<src/<domain>/<domain>.{module,controller,service,schema}.ts>`
- Cross-cutting helpers: `<src/common/...>`

---

## Naming Rules

- Domain names: **singular kebab-case** — `user`, `auth-session`, `webhook` (not `users`, `auth-sessions`)
- File suffixes: `.module.ts`, `.controller.ts`, `.service.ts`, `.schema.ts`, `.spec.ts`
- Symbol names: `PascalCase` for classes/types, `camelCase` for functions/variables, `SCREAMING_SNAKE` for env vars
- DTO types inferred from schema: `export type CreateXDto = z.infer<typeof createXSchema>`

---

## Controllers / Routes

- Versioned prefix: <e.g. `POST /v1/...`>
- Required guard stack: <list in order, e.g. `@UseGuards(JwtAuthGuard)` then `@UseGuards(WorldAccessGuard)`>
- Required filters: <e.g. `@UseFilters(SentryFilter)` on every controller>
- Validation decorators: <e.g. `@ValidatedBody(schema)`, `@ValidatedParam(schema)`, `@ValidatedQuery(schema)`>
- Response shape: every success path returns <e.g. `this.responseService.successResponse(result)`>
- Never manually shape error responses — let the filter handle it

---

## Schemas & Validation

- Validation library: <e.g. Zod>
- Schemas co-located with the module: `<src/<domain>/<domain>.schema.ts>`
- Shared fields: base schema + `.extend()` or `.partial()`
- DTO types: inferred from schema, never hand-written

---

## Services / Data Access

- ORM query rule — multi-tenancy / isolation: <e.g. every world-scoped query must include `worldId` in the `where` clause; missing = data leak>
- Always use `select` — never return raw model
- Never return sensitive fields: <e.g. `passwordHash`, `refreshToken`>
- Wrap all DB calls in try/catch; throw typed exceptions (see Error Handling)
- For methods that need a tenant scope, accept the tenant ID as a parameter — never read it from request-scoped state inside the service

---

## Error Handling

Use the most specific typed exception:

| Situation | Exception |
|---|---|
| Resource not found | `<NotFoundException>` |
| Authorization mismatch | `<ForbiddenException>` |
| Unique constraint violation | `<ConflictException>` |
| Validation failure | `<BadRequestException>` (or auto-thrown by your validation pipe) |
| Unexpected / business-rule error | `<custom AppError class>` |

Do not throw raw `Error` from a service or controller.

---

## Environment Variables

- All new vars documented in `.env.example` with an inline comment describing purpose
- Validated accessors: <e.g. add to `appConfigSchema` in `src/config/app.config.ts` (Zod-validated)>
- Never read `process.env.X` directly outside the config layer

---

## Testing

Pick one:

- [ ] Tests are written **only when explicitly asked** in the session. Do not add tests proactively. Do not flag missing tests in spec review.
- [ ] Tests are **required** for every behavior change. Spec review should flag missing test coverage as a Should-fix.

When tests are written:
- Co-located `<name>.spec.ts` next to the source
- Test runner command: <e.g. `pnpm test -- <path>`>
- Mock pattern: <e.g. `Test.createTestingModule` with `useValue` mocks>

---

## Conventions for spec / plan / build commands

These rules are picked up automatically by `/review-spec`, `/create-plan`, `/continue-plan`:

- Spec template: <path, e.g. `templates/spec.template.md`>
- Plan filename pattern: <e.g. `<NN>-<kebab-name>.md` or `<name>.plan.md`>
- Spec directory: <e.g. `docs/specs/`>
- Plan directory: <e.g. `docs/plans/` or same as spec dir>
- Sections required in every spec (in addition to the defaults): <list any>

---

## Anything else specific to this project

<Free-form section for project-specific rules that don't fit the categories above. Be specific. The commands will read this.>
