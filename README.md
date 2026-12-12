# Project starter

Start a local Git project from an idea. One agent can handle the full workflow.
The generator copies ten files. It installs no tools and sets up no remote.

## Start

Use macOS or Linux with Git 2.28+ and a POSIX shell. Choose `game`, `web`, `cli`,
`infra` or `general` and a new directory under an existing parent.

```sh
./start cli ../bundle-size
cd ../bundle-size
./flow
```

Open the new folder in your coding assistant. Give it the idea and one concrete example.

> Read AGENTS.md. Build a CLI that totals file sizes before upload. Accept paths with
> spaces. If any file is missing, exit unsuccessfully without printing a partial total.
> Keep directories out of scope. Configure and verify the project locally.

For discovery only, ask for a brief and proposed setup before editing. The agent turns
the three questions into a first release. Later, `./flow` lists active changes.

Append `--hook` to the creation command for staged whitespace and conflict checks.
The hook is local, preserves existing hooks and never runs project code.

## Configure once

The agent sets `runner` in [check](template/check) and replaces three failing placeholders
in [quality](template/quality) with strict lint and format checks, build or type checks,
and tests. Document the exact setup and run commands in the new project's README.

Prefer a trusted, preloaded Docker image pinned by digest. Include sh, tar, the toolchain
and locked dependencies. The runner streams tracked and non-ignored files into disposable
storage, excluding `.artifacts`, `.env*`, `*.pem` and `*.key`. Check the inputs for other secrets.
It runs offline as a non-root user with no host mounts. Size the resource limits for
your project. Prepare dependencies separately in an isolated environment.

For a host-only tool such as Xcode, document the exception and set `runner=native`.
Review shell scripts before running them. Git, the wrapper, OpenSpec and Trivy still
run on the host. Use a disposable VM for untrusted or privileged work.

## Daily use

| Command | Use |
| --- | --- |
| `./check style` | Read-only formatting and lint |
| `./check` | Every change, including style, strict build, tests and available spec validation |
| `./check security` | Dependencies, build, infrastructure and non-image releases |
| `./check image PATH.tar` | Each final container archive, including source scans and SBOM generation |
| `./check sbom PATH.cdx.json` | Reassess a saved inventory |

For small fixes, reproduce, repair, inspect and check. For larger work, follow the
[working agreement](template/AGENTS.md). Use one [OpenSpec](https://github.com/Fission-AI/OpenSpec)
change with a proposal, scenarios and ordered tasks. Add design notes when needed.
Without the OpenSpec CLI, review the Markdown manually and report the gap.

For a scenario titled `Missing file`, record the actual observation in `tasks.md`.

```md
- [x] Reject a missing path before printing the total

## Evidence

- Missing file => ran bundle-size with one missing path => exit 1, empty stdout
```

Run `./flow bundle-size` for progress. After the checklist is complete, record any
confirmed blockers with `./flow bundle-size fix "partial total printed"`. Repair and add
evidence for the round using `R1` or `R2` as the title. Stop after two repair rounds.
[Resume](template/.agents/skills/resume-work/SKILL.md) without recounting a round.

Commit the intended files locally. Ask for a [review](template/.agents/skills/adversarial-review/SKILL.md)
of the full diff and the exact commit ID. Run `./flow bundle-size ready REVIEWED_SHA`
with that ID. Append `security` or `image PATH.tar` when applicable. The command checks
evidence labels and confirms the clean revision before and after fresh checks. The reviewer
judges the evidence. Nothing automatically approves, merges, pushes or deploys.

For parallel changes after the first commit, use separate branches and folders, e.g.
`git worktree add -b change/export ../bundle-export main`. Keep one writer per folder.
To adopt starter updates, generate a fresh sibling and selectively port useful changes.

## Container releases

Use a [verified Trivy release](https://trivy.dev/docs/latest/getting-started/installation/).
Keep scan databases current. Updates may require network access. Review gaps in coverage.
Scans block detected secrets and High or Critical vulnerabilities or misconfigurations.

```sh
mkdir -p .artifacts
docker image save --platform linux/amd64 -o .artifacts/app.tar my-app:1.0
./check image .artifacts/app.tar
```

Repeat for each target platform. Keep the CycloneDX component inventory from
`.artifacts/<archive-sha256>.cdx.json` with the release, outside Git. Record the platform
and registry digest separately. Rescan each rebuild.
