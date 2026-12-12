# Working agreement

Read the README and inspect `git status --short --branch`. Preserve unrelated edits.
Follow the latest request. For questions and review-only work, report without changing
files or recording rounds. On the first build, replace the README prompts with project
facts and implement all three project checks in `./check`.

## Quality and release rules

- Commit strict compiler or type-checker settings and strict lint rules for every
  language. Treat first-party warnings as errors. Use syntax or schema validation
  where compilation does not apply. Pin tool versions and lock dependencies where supported.
- Wire real commands into `strict_build`, `strict_lint` and `project_tests`. Run `./check`
  for every change. Fix failures at their source. Never weaken a rule to pass.
  Scope unavoidable exceptions narrowly and document the reason and review date.
- Run `./check security` for dependency, build, container or infrastructure changes
  and before a non-container release. Review lockfiles, secret findings and deployment
  config. Missing tools, failed scans and unsupported targets are gaps to resolve.
- Before shipping a container, run `./check image PATH.tar` on each target platform's
  final single-image archive. Keep the CycloneDX SBOM with its release and record the
  archive hash and deployed digest separately. Rescan with `./check sbom PATH.cdx.json`
  when advisories change. Never ship an unverified rebuild.
- Block on detected secrets and High or Critical vulnerabilities or misconfigurations.
  Triage other findings. Never leak a secret into a report. A scan grants no permission
  to publish, push or deploy.

## Choose the shortest useful path

- **Direct** — For a small fix that preserves intended behavior, reproduce, repair, test
  and inspect the diff. Skip the planning files and `./flow`.
- **Planned** — For new behavior, contract changes, dependent tasks or material risk,
  use one OpenSpec change. Reuse an active change when it covers the request.
- **High impact** — For permissions, sensitive data, migrations or live systems, also
  review failure modes, permissions and recovery before implementation. Confirm the
  target and authorization before irreversible work, deployment or a push.

## Run one planned change

The current agent acts as **Orchestrator**. Bring in a specialist perspective only when
the change needs it. Keep one writer per change. In commands, replace NAME with the
lowercase, hyphenated change name.

1. **Product** — Establish the outcome, non-goals and a testable example. Research
   unfamiliar constraints. Resolve consequential ambiguity with the owner.
2. **Architect** — In `openspec/changes/NAME/`, capture the why in `proposal.md` and
   the behavior in `specs/<capability>/spec.md`. Use `design.md` for significant
   tradeoffs. Use OpenSpec if available, otherwise edit the same Markdown directly.
3. **Planner** — Write one dependency-ordered `tasks.md` with `- [ ]` items. Give each
   scenario a task and a check. Record the base commit if one exists.
4. **Developer and QA** — Run `./flow NAME`. Take the first unblocked task, implement
   it, test the observable result and tick `- [x]` with evidence. Update affected docs.
   Continue within scope. Reopen stale tasks and revise an invalid plan.
5. **Reviewer** — Check requirements, the whole diff and manual scenarios. Use
   [adversarial review](.agents/skills/adversarial-review/SKILL.md) for consequential
   changes. For confirmed blockers after implementation, run `./flow NAME fix "findings"`
   once per batch before repairing. Recheck all findings. Stop on unchanged failures
   or after two repair rounds with blockers still open. Report the needed decision.
6. **Finish** — Only after a passing review, run `./flow NAME ready "review evidence"`.
   Append `security` or `image PATH.tar` when the above rules apply. Default readiness
   covers code changes only. Cover each recorded round by ID, e.g. `R1 invalid input rejected, R2 retry safe`.
   Without the OpenSpec CLI, review the Markdown manually and disclose the gap.
   Require success and no unresolved blockers before syncing specs and archiving.
   Recheck the final tree with `./check`. Report checks, gaps and open findings.

## Hand off cleanly

At unfinished task boundaries, before handoff and after compaction, use
[resume work](.agents/skills/resume-work/SKILL.md). Re-read `./flow NAME` output.
Use local Git checkpoints for coherent work. Stage only intended files, including
`review.md` when created. Keep secrets out of Git. No PR or issue is required.
Never push, publish or deploy as a side effect of completion.
