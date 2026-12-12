# Project starter

Start a solo project with a short working agreement, local Git and one verification command.
Choose a project type to get a relevant first test. Pick the language, engine and deployment
target when the project needs them.

## Start in a minute

From this directory on macOS or Linux with Git 2.28+ and a POSIX shell, run

```sh
./start cli ../bundle-size
cd ../bundle-size
```

The parent directory must exist. The destination must be new. The starter creates eight
files and initializes Git on `main`, with no commits, remotes, hooks or dependency installs.
Use `game`, `web`, `cli`, `infra` or `general`. The type only changes the first verification
exercise in the README. A game with a web UI can use either one.

Open the new folder as the agent's project root. Try this first request.

> Read AGENTS.md. Build a CLI that prints the total byte count of the local files I name.
> Paths may contain spaces. A missing file must fail without printing a partial total.
> Leave directories and remote paths out. Update the README, plan the change, implement
> it and prove it with ./check. Keep all work local.

For an unfamiliar project, replace the last two sentences with “Show me the scenarios and
plan first. Wait before implementing.” Any assistant that can read files can follow
the same workflow. Point it to `AGENTS.md` explicitly if needed.

## What gets loaded

| File in your project | When it matters |
| --- | --- |
| `README.md` | Describe the outcome, setup and first verification exercise. |
| [AGENTS.md](template/AGENTS.md) | Choose the direct or planned path and set boundaries for delivery. |
| [openspec/config.yaml](template/openspec/config.yaml) | Keep one change, one plan and a check for each task. |
| [resume-work](template/.agents/skills/resume-work/SKILL.md) | Recover from a short checkpoint and current evidence after a handoff. |
| [adversarial-review](template/.agents/skills/adversarial-review/SKILL.md) | Challenge a risky plan or change. Stop after two fix rounds and a final recheck. |
| [flow](template/flow) | Show task progress, record repair rounds and check readiness to archive. |
| [check](template/check) | Run local Git checks and the project's real tests. |
| [.gitignore](template/.gitignore) | Exclude common local settings and state. Extend it for your stack. |

## How the hybrid workflow works

The agent chooses the path, writes the plan, tests behavior and judges review findings.
The local [flow command](template/flow) reads the plan and checks the mechanical conditions.
Small fixes skip it. There is no background process or model API to configure.

For a planned change named `bundle-size`, the agent runs these commands from the new project.
Use the actual change name and evidence.

```sh
./flow bundle-size
```

This shows the first unchecked task in `openspec/changes/bundle-size/tasks.md` and any
recorded findings. Work in dependency order. Use `- [ ]` and `- [x]` for tasks.
Once all items are checked, review the implementation against the original scenarios.

**If the review finds blockers**, record one batch before repairing it.

```sh
./flow bundle-size fix "A missing second file prints a partial total"
```

This creates `review.md` beside the plan. Include it in the next local commit. After a
handoff, resume the recorded round without opening another. Reproduce the issue, repair
it, add a regression test and review again. Two rounds are available per change. A repeated
failure with no progress calls for an owner decision. A clean first review uses zero rounds.

**After the reviewer passes the change**, give the command the observed evidence.

```sh
./flow bundle-size ready "R1 missing file exits nonzero with empty stdout, valid files sum to 5"
```

Mention each recorded round (`R1`, `R2`) if present. The command checks for the proposal,
a behavior spec, completed tasks and those references, then runs `./check` again. It can
check that evidence was supplied. The reviewer must decide whether it proves the claim.
Success applies to the current run only. The command never commits, archives or deploys.

## Keep the loop small

**One agent can do the work.** The Planner owns the checklist. The Developer chooses how to
implement each task. Give a fresh reviewer the acceptance scenarios and base commit for
consequential changes. Ask for a concrete counterexample and let a clean review stand.
A useful handoff says what passed, what remains uncertain and what to run next.

**Run the right check.** Here, `./check` tests the generator in temporary directories.
In a new project it exits 2 until you replace the final two lines with the project's
first meaningful check. Keep that command local, reproducible and free from deployments.
Use a manual playthrough, browser exercise or dry run when a unit test cannot show success.

**Use [OpenSpec](https://github.com/Fission-AI/OpenSpec) for planned changes.** The CLI
is optional. Its installed workflows can use the included config. With a CLI on PATH,
`./check` runs `openspec validate --all --strict` when specs or changes exist. Otherwise
it warns and you must review the Markdown yourself. Tests still determine whether the
software works. Keep progress in `tasks.md` and archive verified changes with their specs.

**Keep the target explicit.** For a homelab, VPS or cloud deployment, record the intended
environment, preview, health check and rollback in the change. Pushing to a branch watched
by Flux can trigger a rollout. Keep deployment separate from the local completion loop.
