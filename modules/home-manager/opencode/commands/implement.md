---
description: Run an interactive, slice-by-slice implementation session from a GitHub issue or prompt.
---

Task: $ARGUMENTS

Lead an interactive implementation session through five gated phases. Use the `question` tool at every user checkpoint.

## 1. Intake & Ground

Resolve the task into grounded codebase facts:

- **GitHub issue** (number, `owner/repo#N`, or URL): fetch the issue body, labels, and comments via GitHub tools or `gh`.
- **File path**: read it.
- **Prompt**: use as given. If `$ARGUMENTS` is empty, ask for the issue or prompt via the `question` tool.

Inspect the relevant code, tests, conventions, and `git status` so every factual question is answered from the environment.

**Done when:** every requirement in the input is mapped to concrete files, symbols, and existing verification commands.

## 2. Clarify & Align

Map open scope, behavior, and design decisions as a **frontier** (decisions whose prerequisites are settled and whose facts are already looked up). Ask the whole frontier in one `question` tool round, including workspace setup (stay in current working tree, new branch, new worktree, or user handles git setup). Repeat rounds as answers unblock downstream decisions. If no design decisions are open, ask only workspace setup.

**Done when:** the frontier is empty and every open decision plus the workspace choice is confirmed by the user.

## 3. Slice Plan

Propose a concise plan containing:

- **Acceptance criteria**: checkable, observable conditions that define done for the whole task.
- **Slices**: an ordered sequence of small, vertical **slices**, each naming the files it touches and the check that proves it **green**.

Confirm the plan via the `question` tool. Once approved, if currently in `plan` mode (read-only) and the agent will make edits, stop and tell the user to switch to `build` to begin Phase 4.

**Done when:** the user explicitly approves the acceptance criteria and slice order.

## 4. Implement (Slice by Slice)

Apply the chosen workspace setup first (if a worktree was chosen, create it and move the session into it).

Execute one **slice** at a time:

1. Before starting the slice, ask via the `question` tool how to proceed:
   - Agent implements this slice
   - User implements this slice on their own
   - Adjust remaining slices or inspect details
2. **If agent implements:** implement only the current slice, run its check until **green**, and report what changed and what verified **green**.
3. **If user implements:** briefly recap the slice's target files and **green** check, then wait. Once the user reports back, inspect their diff, run the slice's check, and report whether it is **green** or what still needs attention.

Whenever implementation surfaces a contradiction, constraint, or new decision, pause and reopen the **frontier** via the `question` tool before continuing.

**Done when:** every planned slice is implemented, **green**, and acknowledged by the user.

## 5. Verify & Close

Run the full relevant verification suite (tests, typecheck, lint, build) and inspect `git diff` against every acceptance criterion.

Present:
- Each acceptance criterion with the verification that proved it **green**.
- Summary of changed files.

Ask via the `question` tool whether to commit (and open a PR linking the issue, if started from one) or stop so the user can handle git/PR on their own.

**Done when:** every acceptance criterion is verified **green** and the user's chosen close-out action is complete.
