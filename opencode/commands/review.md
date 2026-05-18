---
description: Read-only code review via the review agent (pass paths, PR scope, or topic)
agent: review
subtask: true
---

Run a **read-only** review.

Primary scope from command arguments (paths, branch, or short summary—may be empty): $ARGUMENTS

Scope rules:

- If the user supplied arguments after the command, focus on those paths, files, or the described change/PR.
- Otherwise, ask what to review; do not guess the whole repo.

Follow the review agent output format (blocker / should-fix / nit, locations first, suggested fixes after). If there is nothing substantive to flag, say so briefly.
