---
name: Todos
description: "Todos (.local/todos.md): read open tasks, add deferred work, update tasks, or sync GitHub-linked tasks."
---

## Workflow

1. Read `.local/todos.md` (local-only, gitignored; create it with `# Todos` if missing).
2. Execute the branch matching the request (combine branches when asked):
   - **Read** (read-only): summarize open `- [ ]` tasks (filtered by topic or query if given) with their heading and any refs.
   - **Add**: place new or deferred tasks under the matching `## <Topic>` heading (creating one if needed).
   - **Update**: tick completed tasks (`- [x]`), revise changed scope or refs, or remove obsolete entries.
   - **Sync**: query GitHub issues and PRs via `gh`, then reconcile GitHub-linked tasks in `.local/todos.md`—updating changed scopes or refs, ticking or removing closed/merged items, and adding newly scheduled issues.
   - **Default** (intent unspecified): run **Read**.
3. Done when:
   - **Read**: every matching open task is accounted for in a read-only summary.
   - **Add / Update / Sync**: every edit is grounded in the request, session work, or live `gh` output, every `## Format` rule holds across all touched lines, and (for **Sync**) every linked issue/PR and any requested target is reconciled against live `gh` state.

## Format

- **Task syntax**: one task per checkbox item as `- [ ] <description>.`; tick completed items as `- [x]`.
- **References**: when a task relates to a GitHub issue or PR, append strictly `Refs #N.` (space-separated when multiple: `Refs #11 #19.`).
- **Structure**: group tasks under `## <Topic>` headings and preserve existing headings and nested task detail.
- **Width**: wrap every line within 120 characters with 2-space hanging indents on wrapped items.
