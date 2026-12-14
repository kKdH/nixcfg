---
name: Journal
description: "Journal (.local/journal.md): log daily work, update Next priorities, or resume after a break."
---

## Workflow

1. Read `.local/journal.md` (local-only, gitignored; create it with `# Journal` and `## Next` if missing).
2. Execute the branch matching the request (combine branches when asked):
   - **Log**: prepend bullet(s) under today's `## YYYY-MM-DD` heading (creating the heading if absent), and refresh `## Next` in place when priorities shift or listed items finish.
   - **Next**: edit `## Next` in place to hold only live resuming steps.
   - **Resume** (read-only): also read `.local/todos.md`, then brief current position, active blockers, and concrete next step(s).
   - **Default** (intent unspecified): run **Log** if work occurred in this session; otherwise run **Resume**.
3. Done when:
   - **Log / Next**: every edit is grounded in the request or session work, every `## Format` rule holds across all touched lines, and `## Next` holds only live priorities.
   - **Resume**: `## Next`, the top daily entry, and `.local/todos.md` are all accounted for in a read-only brief.

## Format

- **Order**: `# Journal` → `## Next` → newest `## YYYY-MM-DD` directly below `## Next` → newest bullets first within each day.
- **Daily entries**: concise past-tense bullets naming concrete artifacts (files, ADRs, issues, PRs, commits) and any context or blockers needed to resume.
- **Width**: wrap every line within 120 characters with 2-space hanging indents on wrapped bullets.
