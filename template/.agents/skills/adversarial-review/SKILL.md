---
name: adversarial-review
description: Challenge a proposal, plan, implementation or its docs against the acceptance scenarios. Use for explicit reviews, consequential changes and targeted rechecks after fixes.
---

# Challenge a claim

Work read-only. Prefer fresh context. State whether this is an independent review
or self-review. Read the goal and scenarios first. Predict a counterexample before
reading the author's conclusion.

- **Plan** — Trace a difficult scenario through the tasks. Look for an omitted dependency,
  unresolved requirement or design choice that could invalidate the plan.
- **Code** — Check the full diff from the base, including staged, unstaged and new files.
  Exercise the real interface or a safe fixture. Verify that tests catch the failure.
- **Risk** — Try a repeat invocation, game restart, failed UI request or interrupted
  rollout as appropriate. Check permissions, isolation and recovery. Avoid live changes.
- **Docs** — Run documented commands and examples against the work. Check that every
  affected doc is updated, each fact has one home and a newcomer can follow it. Flag
  unintended personal information, credentials, internal hostnames and private
  infrastructure addresses. Examples use reserved names such as `example.com`.

Report scope, checks run and gaps. Give each finding an ID, location, trigger, expected
and observed behavior, impact and how to verify it. Separate risks from proven defects.

- **Block** for broken requirements, regressions, material safety risks or missing
  critical evidence. Keep optional improvements separate. No finding quota.
- **Pass** when the evidence supports every scenario and no blockers remain, and only
  for a clean committed candidate.

End every review with this result, filled in:

```text
Verdict: PASS or BLOCK
Review: independent, or self-review approved by the owner
Model: reviewing model, if known
Commit: full reviewed commit ID
Blockers: count and IDs, or 0
Gaps: checks not run, or none
```

For review-only requests, stop here. During implementation, return blockers to the
writer for reproduction and the fix loop in AGENTS.md. Recheck each original ID,
adjacent behavior and the new commit before passing. Escalate unresolved blockers
with the evidence and smallest decision needed. Never weaken a requirement to pass.
