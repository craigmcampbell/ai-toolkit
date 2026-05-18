Review a requirements spec file for completeness, convention alignment, and ambiguities. Output findings in chat only — do not write any files or generate code.

<!--
SETUP — replace these tokens before using:
  {{SPEC_DIR}}         e.g. docs/specs/
  {{CONVENTIONS_DOC}}  e.g. CLAUDE.md
-->

**Target spec:** $ARGUMENTS

Resolve the target using this order:
- A full file path → use directly
- A bare name or step number → look in `{{SPEC_DIR}}` for a matching file; if multiple match, ask
- Empty → use the currently open file; if still ambiguous, ask

(If your project organizes specs into subtrees — e.g. `docs/api/requirements/` and `docs/ui/requirements/` — extend the resolver above to disambiguate by subtree.)

**Steps:**

1. Read the spec file in full. Also read `{{CONVENTIONS_DOC}}` — it has the project's canonical conventions you must check the spec against.

2. **Completeness check** — for each canonical section mark ✅ present, ⚠️ thin, or ❌ missing.
   - **Always expected:** Purpose, Requirements (Must Have at minimum), Acceptance Criteria
   - **Strongly recommended:** Background & Context, Open Questions
   - **Expected when applicable:** Constraints & Assumptions, Reference Material, "Should Have" requirements, "Out of Scope" notes
   - Add any extra sections required by `{{CONVENTIONS_DOC}}`.

3. **Convention alignment check** — cross-reference every rule in `{{CONVENTIONS_DOC}}` and flag anything the spec conflicts with or omits. Be specific — name the rule and the spec line that violates it.

4. **Ambiguity & edge-case pass** — flag:
   - Requirements that mix multiple things into one bullet (split them)
   - Acceptance criteria that can't be tested as written (no measurable outcome, no Given/When/Then)
   - "Should Have" items with no clear deferral criterion
   - Out-of-scope items that overlap with Must Have (contradiction)
   - Multi-step flows with no mid-flow failure handling
   - Status-machine transitions with no invalid-transition handling
   - Pagination not specified for list-returning behaviors
   - Idempotency behavior not specified for repeated calls
   - Unresolved Open Questions that block any AC

5. **If Context7 is configured** for this project (a `context7_*` tool is in the available tool list), use it sparingly for version-current framework API details when alignment depends on it. Skip otherwise.

6. Output in this structure:
```
## Spec Review: <name>

### Completeness
- ✅ Purpose
- ✅ Requirements — Must Have
- ❌ Acceptance Criteria — missing GWT form

### Convention Alignment
- ✅ <rule from {{CONVENTIONS_DOC}}>
- ❌ <rule violated and where>

### Ambiguities & Edge Cases
- ...

### Open Questions to resolve before planning
- ...

### Suggested Additions
- ...
```

If the spec looks solid, end with: *"Spec looks ready — run `/create-plan` to generate the implementation plan."*
