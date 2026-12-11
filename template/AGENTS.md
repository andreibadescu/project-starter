# Working agreement

Read the project README, inspect `git status --short --branch` and identify the starting
commit if one exists. Preserve unrelated edits. Follow the user's latest scope. For a
question or review, give the answer without implementing changes. On the first build,
turn the README prompts into project facts and wire a real test into `./check`.

## Choose the shortest useful path

- **Direct** — For a local fix that preserves intended behavior, reproduce the problem,
  fix it, test it and inspect the diff. No planning files required.
- **Planned** — For new behavior, a changed contract, multiple dependent steps or material
  risk, use one OpenSpec change. Reuse an existing change when it covers the request.
- **High impact** — For permissions, sensitive data, migrations or live systems, use the
  planned path and review failure modes and recovery before implementation. Confirm the
  target and authorization before any irreversible action, deployment or push. A GitOps
  push can deploy.

## Work through a planned change

1. **Product** — Establish the outcome, non-goals and a testable example. Resolve material
   ambiguity with the owner. Proceed on reversible assumptions and state them.
2. **Architect and Planner** — Under `openspec/changes/<change>/`, write `proposal.md`,
   behavior changes in `specs/<capability>/spec.md` and one ordered checklist in `tasks.md`.
   Use `design.md` for significant tradeoffs. Check each scenario has a task and a test.
   Use OpenSpec if available, otherwise edit the same Markdown directly. Record the base
   commit in the plan so a fresh reviewer can find the full diff.
3. **Developer and QA** — Take the next unblocked task. Choose local implementation details,
   test the observable result and tick the task only with evidence. Update affected docs.
   Continue within scope. Revise the plan when evidence invalidates it.
4. **Reviewer** — Check requirements and the complete diff. For consequential changes or
   explicit reviews, follow [adversarial review](.agents/skills/adversarial-review/SKILL.md).
   Use a specialist perspective only when relevant.
5. **Finish** — Run `./check` and any necessary manual exercise. Keep the change open if a
   required check or blocker remains. Once verified, sync behavior into `openspec/specs/`,
   archive the change and recheck the final tree. Report checks, gaps and open findings.

Use local Git checkpoints for coherent work. Stage only the intended files. No PR or
issue is required. Never push, publish or deploy as a side effect of finishing a task.

## Keep context small

Read only the relevant spec, code and tests. At task boundaries during unfinished work,
before handoff and after compaction, use [resume work](.agents/skills/resume-work/SKILL.md).
Trust the current tree and fresh checks over summaries. Keep secrets and private machine
details out of the repository.
