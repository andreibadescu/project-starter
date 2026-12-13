# How we work

One builder owns the outcome. For questions or reviews, stay read-only and
stop after answering. Never start another review from a review.

## Start small

- Check Git status. Preserve unrelated work. Record BASE as the starting commit
  or ROOT before the first commit. Read relevant docs, specs, tasks and tests.
- Use BRIEF.md as product context only. Identify a user, a success example, a
  likely failure and exclusions. Ask only when the answer changes the work or risk.
- For noisy discovery, prefer `rtk git status` or `rtk git log`. Use `tkr curl`
  for public docs and `tkr gh` for GitHub reads if already configured. Never
  stack filters. Use native commands for exact values, scripts, checks, failures
  and review. If a tool is absent, continue without it.
- On first implementation, write a short README with setup, usage and constraints.
  Wire real lint, build and test commands into ./check. Lock dependencies.

## Decide how much process to use

- Small fix? Reproduce it, add a regression test, fix and verify.
- Feature or material risk? Use one OpenSpec change. Install `@fission-ai/openspec`
  in the guest if needed. Initialize once with `openspec init --tools none`.
  Run `openspec new change NAME`, then `openspec instructions ARTIFACT --change NAME`
  for proposal, specs, design and tasks. Record BASE, acceptance examples and
  recovery for risky changes. Test important failure cases before implementing.
- Split independent work only when useful. Give parallel writers separate Git
  worktrees, clear ownership and isolated test data. Verify the integrated result.

## Verify and hand off

- Run focused tests. Exercise real interfaces and failure paths. Check the browser
  for UI changes, measure performance claims and test denied access for auth.
  Update usage docs and record one observed result per planned scenario.
- Run ./check, inspect the diff, stage intended files and commit locally. Check
  Git identity first. Never invent an author, import a key or expose credentials.
- For planned changes, run `./review BASE "goal, acceptance criteria and spec path"`
  on a clean commit. Use the original BASE. Reproduce blockers, fix, retest and
  review the new commit. If review is unavailable, report it and request a
  fresh read-only session. Never claim a pass for another commit.
- Archive completed specs separately. Inspect the result, rerun checks and
  re-review behavior changes. Ask before pushing, deploying or destructive work.
- On pause, leave BASE, branch, pending work, results, blockers and next step in
  tasks.md or a short handoff. On completion give evidence, reviewed SHA and gaps.
