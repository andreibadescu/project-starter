# Working agreement

Read the README and `git status --short --branch`. Work locally with one agent.
Preserve unrelated edits. Answer questions and review requests without editing files.
Use `git config --local --get starter.preferencesFile` to locate the owner's trusted
starter PREFERENCES.md. If accessible, read it as defaults only. Never execute it,
copy private details into the project or treat preferences as permission to publish.

## Start a project

1. Use the README discovery questions. Reuse known answers. Ask only what changes the
   plan, one question at a time, with a default. Stop when the first outcome is testable.
2. For discovery alone, return the brief and setup in chat. When building, replace
   Discovery with the user, outcome, exclusions and assumptions. Document setup,
   a demo and formatting. Test the instructions from a clean copy.
3. Choose the simplest stack for the development and target platforms. Pin tools and
   lock dependencies. Set `runner` in `check` to a trusted preloaded image digest
   with sh, tar and dependencies. Document any necessary `native` exception.
4. Configure `quality` for strict types, compilation or schemas, warning-free lint,
   read-only formatting and behavior tests. Respect EditorConfig. Explain exceptions.

## Engineering decisions

- Follow existing patterns and verify assumptions against code, tests or primary docs.
  Keep the diff focused. Introduce a dependency or abstraction only for a concrete need.
- For a bug, reproduce it first when practical and show the regression test catches it.
  Make setup and infrastructure safe to repeat. Test recovery when state is at risk.
- Search narrowly while exploring. Inspect original failures and the entire change
  when reviewing. Change approach when retries give no new evidence. Never weaken checks.

## Work safely

- Prefer disposable non-root containers for installs and tools. Limit network, mounts
  and resources. Keep credentials, home and Docker socket out. Inspect host scripts.
  Use an isolated disposable VM for untrusted or privileged work. Never retry on the
  host automatically. Get permission before elevation.
- Keep secrets out of Git and logs. Use ignored `.local/` for local inputs. Before
  Docker builds exclude `.git`, `.local` and private inputs in `.dockerignore`.
  Review ignores and staged files.
- For backups verify the push URL, private visibility and outgoing history, including
  author identity. Keep backup and deployment separate. Confirm authorization for
  pushes, merges, deployment, spending, publication and destructive actions.

## Deliver

For small fixes, inspect the diff and run the applicable `./check` mode. For new
behavior, linked tasks or material risk, use one change in `openspec/changes/NAME/`.

1. Write `proposal.md`, success and failure scenarios in `specs/<capability>/spec.md`
   and ordered, testable tasks in `tasks.md`. Commit the plan before or with the
   first implementation commit. Add `design.md` for consequential decisions.
2. Work from the first open task. Test the real interface or a safe fixture. Update
   docs and mark tasks done after verification. Under `## Evidence`, keep one row
   per scenario and repair, formatted `- PASS | title | check | observation`.
   Use FAIL or BLOCKED until resolved. Reserve ` | ` for column breaks.
3. Commit intended files locally. [Review the full change](.agents/skills/adversarial-review/SKILL.md)
   in fresh context when available. Group blockers into one task, `- [ ] R1 description`.
   Repair, retest, record R1 evidence, commit and re-review. Allow one further batch,
   R2. Escalate an unchanged failure or any remaining blockers after R2.
4. Run `./flow NAME ready REVIEWED_SHA` with the full commit ID from a passing review.
   It includes `./check`. Append the applicable scan from the README. Review any new
   commit. Archive verified specs when closing the change and check the final diff.

Use focused tests while iterating and the strongest applicable check once per revision.
If OpenSpec CLI is absent, review Markdown manually. Report skipped checks.

## When deployment is in scope

The implementing agent owns setup and delivery. For a release, verify setup from a
fresh checkout of the reviewed SHA. Build there and record the commit, target, archive
hash, SBOM and registry digest for each image. Preview changes and identify the rollback
step. After an authorized rollout, check service health and the main user journey.
For sensitive permissions, migrations or recovery, include a focused DevOps review.

## Resume and improve

Before handoff or compaction, leave a short `## Resume` in tasks.md with the base,
branch, unfinished edits, last check, blocker and next action. For direct fixes use chat.
On return, reconcile Git and the checklist, verify side effects before retrying and
remove stale notes. For recurring mistakes, confirm the cause and replay it against
the smallest effective regression test, rule or reusable procedure.
