---
name: resume-work
description: Checkpoint or resume an unfinished change after a handoff, compaction, interruption or tool switch. Reconcile the task list with local Git and actual checks.
---

# Continue one change

Keep one temporary `## Resume` section at the end of the active `tasks.md`. Replace
it at meaningful boundaries. For a direct fix use the handoff message instead.

- Goal, scope and link to acceptance scenarios.
- Base commit, branch or worktree, unfinished paths and any unsaved changes.
- Last observed check, gaps, blocker and next concrete action.

Exclude secrets, logs and chat history. For another machine, identify the exact
commit to transfer. A checkpoint grants no permission to push or deploy.

1. Re-read AGENTS.md, the request and relevant change. Match any active changes
   to the request. Clarify only if still ambiguous.
2. Check branch, commits, staged and unstaged diffs and untracked files. Compare
   with the base. Preserve unrelated edits and flag missing work before proceeding.
3. Recheck the last boundary with the smallest meaningful test. Correct stale
   checkboxes. Verify side effects before retrying interrupted operations.
4. Run `./flow NAME` for planned work. Resume an existing repair without counting
   it again. Remove the note when resolved. Keep durable decisions in design or README.
