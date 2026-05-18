# ai-setup — Reusable AI tooling

A reusable repository of commands, skills, and agents for three editors:

- `claude/` — slash commands for Claude Code
- `cursor/` — skills for Cursor
- `opencode/` — commands, agents, and plugins for OpenCode

All three share the same **spec → plan → build** flow:

| Step | Command | What it does |
|---|---|---|
| Review the spec | `/review-spec <target>` | Read-only critique. Flags missing sections, convention conflicts, ambiguities. Writes nothing. |
| Create the plan | `/create-plan <target>` | Generates a checklist-based plan file from the spec. |
| Build, one task at a time | `/continue-plan <target>` | Executes the next unchecked task, ticks the box, stops. |
| (Optional) Add tests | `/create-unit-tests <target>` | Generates unit tests for the current file. Off by default — not used unless explicitly invoked. |

---

## Placeholder tokens

Every file in this repo uses `{{DOUBLE_BRACE}}` tokens for project-specific values. When you pull a file into a new project, do a find-and-replace on these tokens.

| Token | What it is | Examples |
|---|---|---|
| `{{SPEC_DIR}}` | Directory holding requirement spec files. | `docs/specs/`, `docs/api/requirements/`, `requirements/` |
| `{{PLAN_DIR}}` | Directory holding plan files. | `docs/plans/`, `docs/api/plans/`, `plans/` |
| `{{PLAN_NAMING}}` | How plan files are named. | `NN-<name>.md`, `<name>.plan.md` |
| `{{CONVENTIONS_DOC}}` | Project rules doc the commands cross-reference. | `CLAUDE.md`, `AGENTS.md`, `docs/CONVENTIONS.md` |
| `{{SRC_ROOT}}` | Where source lives. | `src/`, `apps/api/src/`, `packages/api/src/` |

### Per-tool default suggestions

If you have no preference, these are sensible defaults:

- **Claude Code** — `CLAUDE.md` for `{{CONVENTIONS_DOC}}`. Slash commands live in `.claude/commands/`.
- **Cursor** — `CLAUDE.md` for `{{CONVENTIONS_DOC}}` (Cursor reads it too). Skills live in `.cursor/skills/<name>/SKILL.md`.
- **OpenCode** — `AGENTS.md` for `{{CONVENTIONS_DOC}}` (OpenCode's native convention). Commands live in `.opencode/commands/`, agents in `.opencode/agents/`.

---

## Project conventions doc

The commands don't embed any project-specific rules. Instead, they instruct the model to read your project's conventions doc (`{{CONVENTIONS_DOC}}`) and cross-reference it during spec review and plan creation.

A useful conventions doc typically covers:

- Module / file layout (`{{SRC_ROOT}}/<domain>/...`)
- Naming rules (singular vs plural, case style)
- Required guard / middleware / interceptor stacks
- Validation approach (Zod, class-validator, etc.)
- Response envelope conventions
- Multi-tenancy / row-level isolation rules
- Error-handling conventions
- Test conventions ("do not generate unit tests unless asked", etc.)

The commands will pick these up automatically — no need to duplicate the rules into the commands themselves.

---

## Quick install

```bash
# Claude Code
cp -r claude/commands/* ~/your-project/.claude/commands/

# Cursor
cp -r cursor/skills/* ~/your-project/.cursor/skills/

# OpenCode
cp -r opencode/commands/* ~/your-project/.opencode/commands/
cp -r opencode/agents/*   ~/your-project/.opencode/agents/
cp -r opencode/plugins/*  ~/your-project/.opencode/plugins/
```

Then do a search-and-replace on the `{{TOKENS}}` for that project's values.
