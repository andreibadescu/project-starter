---
name: adversarial-review
description: Challenge a proposal, plan or implementation against its acceptance scenarios. Use for explicit reviews, consequential changes and targeted rechecks after fixes.
---

# Try to disprove one claim

Review without editing tracked work. Prefer a fresh context when available. Start with
the request, scope and acceptance scenarios. Predict a counterexample before reading the
author's conclusion. Identify the base revision and state whether this is an independent
review or a self-review. Never require a quota of findings.

## Pick the relevant checks

- **Plan** — Trace one difficult scenario through the tasks. Find an omitted dependency,
  unstated product choice or architecture decision that would make the plan fail.
- **Implementation** — Inspect the full change from its base, including local and staged
  edits and relevant new files. Trace an input to an observable outcome. Try a boundary
  the happy path misses. Confirm the test would catch the defect.
- **Specialist** — Choose by risk. Try a repeated or interrupted operation for a CLI,
  pause and resume for a game, an empty or failed state for a UI, or a rollback after
  partial rollout for infrastructure. Check permissions and data isolation when relevant.
  Use local fixtures or read-only evidence. Keep live resources untouched during review.

## Return a verdict

Report scope, checks actually run and gaps. Give each finding a stable ID, location,
trigger, expected and observed behavior, impact and the smallest verification step.
Separate demonstrated failures from untested risks. Skip personal style preferences.

- **Block** for a violated requirement, regression, material safety risk or missing critical evidence.
- **Pass** when the reviewed scope has sufficient evidence and no blockers. List optional
  improvements separately. A clean result is valid.

## Close the loop

For a review-only request, return findings and stop. During implementation, reproduce
each blocker or refute it with evidence. For planned work the coordinator records one
`./flow NAME fix "findings"` per confirmed batch after the initial checklist is complete.
The developer repairs confirmed defects and adds
a regression check when practical. Re-run affected checks and review the fix against the
original failure and adjacent behavior. Keep the original ID. Recheck the complete change
if the fix alters scope or design.

Allow at most two rounds of fixes per change, then a final verification. Stop earlier
if evidence stops improving or the same failure recurs unchanged. Report unresolved IDs,
evidence and the smallest decision needed. Never relax a requirement to get a pass.
