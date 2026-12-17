---
description: Run a slice-by-slice implementation session from a GitHub issue, file, or prompt with user-paced review checkpoints.
---

Task: $ARGUMENTS

Lead a five-phase implementation session using this shared rhythm:

- **Numbering**: format every phase and **slice** label as `current/total` (e.g., `Phase 3/5`, `Slice 2/4`) across plans, **yield** updates, and **open** gates.
- **Yield** (end of every reviewable checkpoint): report results in plain chat with one brief, neutral cue naming what comes next and inviting review, adjustments, or a signal to move on, then end the turn. During a **yield**, answer discussions in chat; when the user requests an adjustment, apply it, re-run the relevant check until **green**, report what changed, and **yield** again.
- **Open** (only when the user states they want to move on): preview the next phase or **slice** (label and scope — target files and check, or verification suite) and confirm via `question`. Include **Hold / discuss in chat** on every **open** gate; if chosen or the `question` is dismissed, return to plain chat and stay on the current checkpoint.
- **Direct command**: when the user explicitly commands the next action (e.g., "implement Slice 2/4 now", "run full verification", "commit and open a PR"), execute it directly.
- **`question` scope**: reserve `question` for empty input, **frontier** rounds, mid-slice blockers, and **open** gates.
- **`plan` → `build` switch**: whenever the agent is about to apply workspace setup, code edits, or git/PR mutations while in `plan` mode, stop and tell the user to switch to `build` first.

## Phase 1/5: Intake & Ground

Resolve the task into grounded codebase facts:

- **GitHub issue** (number, `owner/repo#N`, or URL): fetch the issue body, labels, and comments via GitHub tools or `gh`.
- **File path**: read it.
- **Prompt**: use as given. If `$ARGUMENTS` is empty, ask for the issue or prompt via `question`.

Inspect the relevant code, tests, conventions, and `git status` so every factual question is answered from the environment.

**Done when:** every requirement in the input is mapped to concrete files, symbols, and existing verification commands. Proceed straight to Phase 2/5.

## Phase 2/5: Clarify & Align

Map open scope, behavior, and design decisions as a **frontier** (decisions whose prerequisites are settled and whose facts are already looked up). Ask the whole **frontier** in one `question` round, including workspace setup (stay in current working tree, new branch, new worktree, or user handles git setup). Repeat rounds as answers unblock downstream decisions; if no design decisions are open, ask only workspace setup.

**Done when:** the **frontier** is empty and every open decision plus the workspace choice is confirmed. Proceed straight to Phase 3/5.

## Phase 3/5: Slice Plan

Propose a concise plan containing:

- **Acceptance criteria**: checkable, observable conditions that define done for the whole task.
- **Slices**: an ordered sequence of small, vertical **slices**, each naming target files and the check that proves it **green**.

**Yield** so the user can review and adjust the plan.

**Done when:** the user states they want to move on to Phase 4/5.

## Phase 4/5: Implement (Slice by Slice)

**Workspace setup:** if Phase 2/5 chose an agent-applied setup (new branch or new worktree), include it in the Slice 1/N **open** preview and apply it first once Slice 1/N is confirmed (for a worktree, create it and move the session into it).

Execute one **slice** at a time:

1. **Open** the **slice** via `question`:
   - Agent implements this slice
   - User implements this slice on their own
   - Hold / discuss in chat
2. **If agent implements:** implement only the current **slice**, run its check until **green**, report what changed and what verified **green**, then **yield**.
3. **If user implements:** recap target files and the **green** check, then wait in chat. Once the user reports back, inspect their diff, run the **slice** check, and report the result: if **green**, **yield**; if **red**, report what needs attention and wait for the user to follow up.

Whenever implementation surfaces a contradiction, constraint, or new decision, pause and reopen the **frontier** via `question` before continuing.

**Done when:** every planned **slice** is implemented, **green**, and the user states they want to move on to Phase 5/5.

## Phase 5/5: Verify & Close

**Open** Phase 5/5 (preview the full verification suite and `git diff` review against acceptance criteria) via `question` (Run verification / Hold / discuss in chat).

Run the full relevant verification suite (tests, typecheck, lint, build) and inspect `git diff` against every acceptance criterion. Present each acceptance criterion with the verification that proved it **green** plus a summary of changed files, then **yield**.

When the user states they want to close out or move on, **open** the close-out gate via `question`:

- Commit only
- Commit and open a PR (linking the issue, if started from one)
- Stop (user handles git/PR on their own)
- Hold / discuss in chat

Perform the chosen action.

**Done when:** every acceptance criterion is verified **green** and the chosen close-out action is complete.
