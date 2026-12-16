---
name: Journal
description: "Journal (.local/journal.md): wrap up or switch tasks (Ready-to-Resume), log daily work, or resume after a break."
---

## Workflow

1. Read `.local/journal.md` (local-only, gitignored; create it with `# Journal` and `## Ready to Resume` if missing).
2. Execute the branch matching the request (combine branches when asked):
   - **Wrap-up** (interactive **closure** ritual for switching or stopping):
     1. Ground against the environment: read `.local/todos.md` (if present) and inspect `git status` alongside session work.
     2. Classify the active task as **paused** (unfinished) or **finished**, then draft the concrete wrap-up:
        - **Paused**: a `## Ready to Resume` entry (`Where`, `Remains`, `Resume at`) plus today's `## YYYY-MM-DD` log bullet if work occurred.
        - **Finished**: today's `## YYYY-MM-DD` log bullet, matching `.local/todos.md` ticks (via the `todos` skill), clearing the finished task from `## Ready to Resume`, and any dirty working-tree items needing action.
     3. Confirm the drafted **closure** or **Ready-to-Resume** plan (and any dirty git state or deferred todos) via the `question` tool in one round.
     4. Re-read `.local/journal.md` and apply targeted edits for the confirmed plan (and `.local/todos.md` via the `todos` skill when applicable), then print a brief **closure** confirmation stating what is closed or parked and, if paused, the exact `Resume at` line.
   - **Log**: prepend bullet(s) under today's `## YYYY-MM-DD` heading (creating the heading if absent), and update or remove the current task's `## Ready to Resume` entry if affected.
   - **Resume** (read-only): also read `.local/todos.md`, then brief active `## Ready to Resume` plan(s) (leading with `Resume at`), recent context from the top daily entry, and open `.local/todos.md` items.
   - **Default** (intent unspecified): run **Log** if work occurred in this session; otherwise run **Resume**.
3. Done when:
   - **Wrap-up**: `git status`, `.local/journal.md`, and `.local/todos.md` are checked; the user confirmed the plan via `question`; every touched file satisfies `## Format` (preserving unrelated `## Ready to Resume` entries); every open loop is closed or externalized; and the closing confirmation is printed.
   - **Log**: every edit is grounded in the request or session work, every `## Format` rule holds across all touched lines, and unrelated `## Ready to Resume` entries are preserved.
   - **Resume**: `## Ready to Resume`, the top daily entry, and `.local/todos.md` are all accounted for in a read-only brief.

## Format

- **Order**: `# Journal` → `## Ready to Resume` → newest `## YYYY-MM-DD` directly below → newest bullets first within each day.
- **Ready to Resume**: active, in-flight tasks only (queued backlog lives in `.local/todos.md`). Scope edits strictly to the current task's entry (matched by task, issue, or branch) so parallel sessions' entries stay intact; write `_None._` only when no active entries remain. Keep each entry sticky-note brief (intent and entry point, leaving routine commands and file lists to the repo):
  - `- **<Task>** (<issue/branch ref if any>)` with 2-space-indented sub-bullets:
    - `**Resume at:**` single clear first step to pick back up.
    - `**Where:**` brief current position.
    - `**Remains:**` what is left or still open.
- **Daily entries**: concise past-tense bullets naming concrete artifacts (files, ADRs, issues, PRs, commits) and any context or blockers needed later.
- **Width**: wrap every line within 120 characters with 2-space hanging indents on wrapped bullets.
