# Working agreement

Read the README and `git status --short --branch`. Preserve unrelated edits. Answer
questions and review requests without editing files. Work locally by default.

## Discover and configure once

1. Run `./flow` for starter questions or active work. Reuse known answers. Ask one
   question at a time when it changes the plan. Offer a default and its tradeoff.
   Stop when you can test the first useful outcome. Label assumptions.
2. For discovery alone, return the brief and recommended setup in chat. When building,
   replace README Discovery with First release. Capture the user, outcome, exclusions
   and constraints. Give each fact one home. Keep detailed scenarios in OpenSpec.
3. Choose the simplest stack for the development and target platforms. Respect existing
   conventions. Pin tools and lock dependencies. Document setup, run and format commands
   in the README and test them from a clean copy. Report any gaps.
4. Prefer a disposable non-root container for installs, tools and development. Restrict
   network and mounts. Keep credentials, home, SSH agent and Docker socket out. Inspect
   unfamiliar changes before copying them back. Use an isolated disposable VM for
   untrusted or privileged work. Get authorization before elevation.
5. Set `runner` in `check` to a trusted preloaded image@sha256:digest with dependencies,
   sh and tar. Checks run offline on a copy. Document any necessary `native` exception.
   Never fall back to the host on failure. Review host scripts before running them.
6. Configure `quality` for every first-party language. Enforce strict compilation, types
   or schemas, zero-warning lint, check-only formatting and behavior tests. Respect
   EditorConfig. Format only intended files. Give exceptions a reason and review date.

## Deliver

Use one agent by default. For **small fixes**, reproduce, repair, inspect the diff and
run the checks below. For **new behavior, linked tasks or significant risk**, use one
change under `openspec/changes/NAME/` and follow these steps.

1. **Design** the outcome in `proposal.md` and success and failure scenarios in
   `specs/<capability>/spec.md`. Add `design.md` for consequential decisions. Consider
   permissions, sensitive data and rollback. Challenge risky assumptions before coding.
2. **Plan** in `tasks.md`. Record the base commit if available. Order small tasks by
   dependency and name a check for each. Run `./flow NAME` to find the next task.
3. **Build** one task at a time. Exercise the real interface or a safe fixture. Mark
   `- [x]` only after verification. Update docs. Under `## Evidence` in tasks.md, write
   `- Exact scenario title => check performed => observed result` per scenario.
   [Checkpoint or resume](.agents/skills/resume-work/SKILL.md) at handoff or compaction.
4. **Review** intended local commits from the base. [Challenge the full change](.agents/skills/adversarial-review/SKILL.md)
   in fresh context when available. For confirmed blockers record one `./flow NAME fix "findings"`
   per batch. Repair, retest and add an evidence row for each round using R1 or R2 as
   its title. Commit the updated evidence and review.md with the fix. Re-review.
   Escalate unchanged failures or blockers remaining after two rounds.
5. **Verify** using `./flow NAME ready REVIEWED_SHA` with the full commit ID from the
   passing review. Append the applicable scan below. Re-review any new commit. Sync
   and archive verified specs when closing the change. Recheck the final tree.

## Check and hand off

Run `./check` on every change. Add `security` for dependency, build, infrastructure
or non-image release work. Use `image PATH.tar` for each final container platform.
Keep its SBOM, archive hash and deployed digest with the release. Block on detected
secrets, High or Critical vulnerabilities or misconfigurations and missing required
checks. If OpenSpec CLI is absent, review Markdown manually and report the gap.

Use specialists only where useful. Give each helper a goal, allowed paths, inputs and
a check. Keep one writer per worktree. Return results, evidence, gaps and next steps.
For a consequential choice, explain the options, tradeoffs and recommendation.
Keep secrets out of Git and reports. Get owner approval for merges, pushes, deploys,
spending and destructive actions. A GitOps push can deploy.

When a mistake repeats, confirm the cause. Add the smallest effective prevention.
Prefer a regression test for detectable errors, a rule for judgment, or a skill for
repeated procedures. Replay failing and valid cases. Keep evidence with the change.
