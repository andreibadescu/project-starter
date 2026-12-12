# Working agreement

Read the README and inspect `git status --short --branch`. Preserve unrelated edits.
Answer questions and review requests without changing files or recording fix rounds.

## Discover the first useful release

Use `./flow` to see the starter questions or active changes. Reuse answers from the
request and repo. Ask one question at a time only when the answer changes the plan.
Offer a default and explain its tradeoff. Stop asking once the first outcome is testable.

Summarize who benefits, the smallest useful result, a success and failure example,
exclusions and constraints. Label assumptions. For discovery alone, return this brief
and a recommended setup in chat. When building, rename `## Discovery` to
`## First release` and replace the prompts with scope. Put detailed scenarios in OpenSpec.
Revisit only what changes.

## Configure the project

- Respect existing conventions. Choose the simplest stack that meets the brief. Identify
  the development and target platforms separately. Explain the main tradeoff. Resolve
  consequential decisions with the owner and proceed on reversible defaults.
- Prefer a disposable non-root container with a trusted pinned image. Limit network and
  writable mounts. Keep credentials, home, SSH agent and Docker socket out. For unfamiliar
  code use a throwaway copy without host mounts and review edits before copying back.
  Isolate untrusted or privileged work in a disposable VM. Limit native exceptions to
  the needed step or device. Explain why and get explicit authorization for elevation.
  Never silently retry a failed container command on the host.
- Implement the environment and tool configs the first release needs. Pin tools and lock
  dependencies. Write exact setup, run and format commands in the README. Test them from
  a clean checkout or equivalent scratch copy. Report anything you couldn't verify.
- Wire `./check` for every first-party language. Use `strict_lint` for read-only formatting
  and lint, `strict_build` for strict compilation, types or schemas, and `project_tests`
  for behavior. Treat warnings as errors. Follow `.editorconfig`. Format only intended files.
  Keep exceptions narrow, with a reason and a review date.

## Deliver the change

1. **Orchestrator** — For a small fix, reproduce, repair, inspect the diff and run `./check`.
   Use the planned path below for new behavior, linked tasks or significant risk.
2. **Product and Architect** — In `openspec/changes/NAME/`, write `proposal.md`, testable
   scenarios in `specs/<capability>/spec.md` and significant decisions in `design.md`.
   Review sensitive data, permissions and recovery up front.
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

## Prevent repeat mistakes

When a failure recurs, confirm the same cause from tests, reviews or Git history. Prefer
a regression test or automated check for a detectable error, a short rule for a judgment
call, or an existing skill for a repeated procedure. Pick the smallest effective change.
Replay the failure and a valid case. Record the evidence in the change or commit. Keep
fixes local and suggest broadly reusable improvements to the owner. Skip a separate log.
