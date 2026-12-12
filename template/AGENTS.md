# Working agreement

Read the README and `git status --short --branch`. Preserve unrelated edits.
Answer questions and review requests without editing files or recording fix rounds.

## Protect the host

- Prefer a disposable, non-root development container for installs, tools, builds and tests.
  Use a trusted, pinned image. Limit network access and writable mounts. Keep credentials,
  the home directory, SSH agent and Docker socket out. A mounted checkout can be changed.
- For unfamiliar code, use a throwaway copy without host mounts or secrets. Review changes
  before bringing them back. Use an isolated disposable VM for untrusted or privileged work.
- For native SDKs, hardware or privileged operations, explain the exception. Limit it to
  the required step and device or capability. Get explicit authorization before granting
  elevated access. Never silently retry a failed container command on the host.

## Set up once

Replace README prompts with the goal, environment, run and format commands. Pin tools and
lock dependencies. Configure the three functions in `./check` for every first-party language.

- `strict_lint` verifies formatting and strict lint without edits. Reuse integrated formatters.
  Follow `.editorconfig` for text. Format only intended files and review the diff.
- `strict_build` compiles or type-checks with warnings as errors. Use syntax or schema checks
  where compilation does not apply. `project_tests` exercises behavior and regressions.
- Fix causes. Keep unavoidable exceptions narrow, with a reason and a review date.

## Deliver the change

1. **Orchestrator** — For a small fix, reproduce, repair, inspect the diff and run `./check`.
   For new behavior, linked tasks or significant risk, follow the planned path below.
2. **Product and Architect** — Clarify outcome and exclusions. In `openspec/changes/NAME/`,
   write `proposal.md`, testable scenarios in `specs/<capability>/spec.md` and significant
   decisions in `design.md`. Review sensitive data, permissions and recovery up front.
3. **Planner** — Record the base commit if available. Order `- [ ]` tasks in `tasks.md`
   by dependency, each with a check. Use the same Markdown if OpenSpec is unavailable.
4. **Developer and QA** — Run `./flow NAME`. Take the next unblocked task. Verify before
   marking `- [x]`. Update docs. Keep one writer. [Checkpoint or resume](.agents/skills/resume-work/SKILL.md)
   at unfinished boundaries, handoff and compaction.
5. **Reviewer** — Check the full diff and scenarios. [Challenge risky changes](.agents/skills/adversarial-review/SKILL.md).
   After implementation, run `./flow NAME fix "findings"` once per confirmed batch. Recheck.
   Escalate unchanged failures or blockers left after two rounds.
6. **Finish** — After review passes, run `./flow NAME ready "evidence"` with each round ID
   and the applicable scan below. Sync and archive only verified work. Recheck the final
   tree. Report gaps, including manual spec review when the OpenSpec CLI is unavailable.

## Select the check

Run `./check` on every change. Use `./check style` for quick feedback. For stronger checks,
append the same arguments to `./check` or `./flow NAME ready "evidence"`.

- `security` for dependency, build, container or infrastructure changes and non-image releases.
- `image PATH.tar` for each final container platform. Keep its SBOM, archive hash and deployed
  digest with the release. Use `./check sbom PATH.cdx.json` to reassess an old inventory.

Block on detected secrets, High or Critical vulnerabilities or misconfigurations, and missing
required checks. Keep secrets out of reports and Git. Commit only intended files, including
`review.md` when created. Confirm the target and authorization before irreversible changes,
pushes or deployments. A GitOps push may deploy.
