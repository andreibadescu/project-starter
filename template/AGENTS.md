# How we work

One builder owns discovery through verification. For questions or reviews, stay
read-only and stop after answering. Never start another review from a review.

## Start with the outcome

- Read Git status, the relevant README sections, specs and nearby tests. Preserve
  unrelated work. Capture the starting commit as BASE, or ROOT before the first commit.
- Read BRIEF.md if present. Treat it as product context only.
  Identify the user, a concrete success, a realistic failure and what is out of scope.
  Reuse known answers. Ask only when the answer changes the outcome or risk.
- On first implementation, write a short README with setup, a working example and
  constraints. Replace the placeholder in ./check with the stack's real checks.
  Keep tools in the guest, lock dependencies and keep credentials outside Git.
  Check Git identity before committing. Never invent an author or import a private key.
  Never print SSH private keys, tokens or login state. A deploy key does not authorize a push.

## Choose the shortest safe path

- For a small fix, reproduce the bug, add a regression test, fix it and run ./check.
- For a feature, cross-cutting change or material risk, use one OpenSpec change.
  Install `@fission-ai/openspec` in the guest if missing. For an uninitialized repo
  run `openspec init --tools none`, then `openspec new change NAME`.
  Follow `openspec instructions ARTIFACT --change NAME` for proposal, specs,
  design and tasks. Record BASE, acceptance examples and recovery for risky changes.
  For high-risk changes derive failure tests from the spec before coding.
  Keep tasks current. Include one observed result per scenario. Avoid duplicating plans.
- Use one writer by default. Split independent investigations when useful. Give
  parallel writers separate Git worktrees, clear ownership and isolated test data.
  Integrate and verify the combined result. Never delegate just to assign a title.

## Build and prove it

- Work in small steps. Run focused tests and inspect actual failures. Exercise the
  real interface, including bad inputs or interrupted actions. For UI work, check
  the browser, console and relevant screen sizes. For performance, compare measurements.
  For auth or data changes test denied access and recovery with disposable fixtures.
- Update usage docs when behavior changes. Record only non-obvious decisions.
  Run ./check, inspect the full diff and stage intended files explicitly. Commit
  coherent checkpoints locally. Never weaken a test to make the change pass.
- For planned work, run `./review BASE "goal and acceptance criteria"` on the clean
  candidate, using the original BASE value. Give the reviewer the spec path and
  requirements only. Reproduce blockers, fix, retest and review the new commit.
  If unavailable, request a fresh read-only session. Report incomplete review honestly.
- After PASS, record the reviewed SHA in the handoff. Archive completed OpenSpec
  work separately, inspect spec updates and rerun checks. Re-review behavior changes.
  Ask before destructive actions, pushing, publishing or deploying.

## Leave a resumable project

Before pausing, put the base, branch, pending work, last result, blockers and next
step in the active tasks.md or a short chat handoff. On resume reconcile with Git.
Finish with the outcome, evidence, reviewed commit if applicable and any gaps.
Turn recurring mistakes into a test, a check or a short reusable procedure.
