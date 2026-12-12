# Working agreement

Read the README and `git status --short --branch`. Preserve unrelated edits. Work locally
with one agent by default. Answer questions and review requests without editing files.

## Start a project

1. Run `./flow`. Reuse known answers. Ask only what changes the plan, one question at
   a time, with a recommended default. Stop when the first outcome is testable.
2. For discovery alone, return the brief and setup in chat. When building, replace
   README Discovery with the user, outcome, exclusions and assumptions. Document
   setup, a demo and formatting. Test the instructions from a clean copy.
3. Choose the simplest stack for the development and target platforms. Pin tools and
   lock dependencies. Set `runner` in `check` to a trusted preloaded image digest
   with sh, tar and dependencies. Document any necessary `native` exception.
4. Configure `quality` for strict types, compilation or schemas, warning-free lint,
   read-only formatting and behavior tests. Respect EditorConfig. Explain exceptions.

## Work safely

- Prefer disposable non-root containers for installs and tools. Limit network, mounts
  and resources. Keep credentials, home and Docker socket out. Inspect host scripts.
  Use an isolated disposable VM for untrusted or privileged work. Never retry on the
  host automatically. Get permission before elevation.
- Keep secrets out of Git and logs. Review ignores and staged changes before committing.
  Confirm the target and authorization before pushes, merges, deployment, spending or
  destructive actions. Keep GitHub backups separate from branches watched by Flux.

## Deliver

For small fixes, reproduce, repair, inspect the diff and verify. For new behavior,
linked tasks or material risk, use one change in `openspec/changes/NAME/`.

1. Write `proposal.md`, success and failure scenarios in `specs/<capability>/spec.md`
   and ordered, testable tasks in `tasks.md` before coding. Add `design.md` for
   consequential decisions. Consider permissions, data loss and rollback.
2. Run `./flow NAME`. Use focused tests as you work. Exercise the real interface or
   a safe fixture. Mark tasks done after verification. Update docs. Under `## Evidence`,
   keep one `- PASS | title | check | observation` row per scenario and repair.
   Reserve ` | ` for column breaks. Describe shell pipelines in words. Use FAIL or
   BLOCKED for unresolved results. Replace the row after retesting.
3. Commit intended files locally. [Review the full change](.agents/skills/adversarial-review/SKILL.md)
   in fresh context when available. Run `./flow NAME fix "confirmed blockers"` once
   per batch. Complete the repair task, record R1 or R2 evidence, commit and re-review.
   Escalate an unchanged failure or blockers remaining after two repairs.
4. Run `./flow NAME ready REVIEWED_SHA` with the full commit ID from a passing review.
   It includes `./check`. Append the applicable scan from the README. Review any new
   commit. Archive verified specs when closing the change and check the final diff.

Use focused searches and short output. Read original failures and review the full diff.
Run the strongest applicable check once per unchanged revision. Report skipped checks.
If OpenSpec CLI is absent, review specs manually. Keep image inventory and digest with
the release. Change approach when retries give no new evidence. Never weaken checks.

## Resume and improve

Before handoff or compaction, leave a short `## Resume` in tasks.md with the base,
branch, unfinished edits, last check, blocker and next action. For direct fixes use chat.
On return, reconcile Git and the checklist, verify side effects before retrying and
remove stale notes. For recurring mistakes, confirm the cause and replay it against
the smallest effective regression test, rule or reusable procedure.
