---
name: resume-work
description: Checkpoint an unfinished change or resume after a handoff, compaction, interrupted session or tool switch. Reconcile the task list with local Git and actual checks.
---

# Continue one change

## Leave a checkpoint

Keep one short `## Resume` section at the end of the active OpenSpec `tasks.md`. Replace
it at meaningful boundaries and before a planned handoff. Keep the checklist authoritative.
For an interrupted direct fix, put the same short note in the handoff message instead.

- Goal and scope, with a pointer to the acceptance scenario.
- Base commit before work, current worktree or branch, and paths with unfinished edits.
- Last observed check and result. Name anything untested.
- Open decision or blocker and the next finding to recheck. Leave the round count in `review.md`.
- Next concrete action, including a command if useful.

Keep secrets, logs and chat history out. A different checkout sees only transferred work.
For a cross-machine handoff, identify the exact local commit to transfer and any unsaved
changes. A checkpoint grants no permission to push, publish or deploy.

## Recover

1. Re-read `AGENTS.md`, the current request and the relevant change. If multiple changes
   are active, match the request to one. Ask only if the choice remains ambiguous.
2. Inspect `git status --short --branch`, the latest commit if present, staged and unstaged
   changes, and relevant untracked files. Compare to the recorded base if available.
   Preserve unrelated edits. Flag missing commits or mismatched worktrees before relying on them.
3. Recheck the last boundary with the smallest meaningful test. Reopen stale checkboxes.
   If a supposedly pending task already works, verify and mark it instead of repeating it.
   Confirm the actual state before retrying any interrupted operation with side effects.
4. For a planned change, run `./flow NAME` to recover the recorded rounds and first open task.
   Resume a recorded repair without counting it again. Stay within the original scope.
   Remove the temporary note when resolved. Keep durable decisions in the design or README.
