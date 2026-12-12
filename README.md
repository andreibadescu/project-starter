# Project starter

One developer, one agent and local Git. The [working agreement](template/AGENTS.md)
covers the workflow. No background service, automatic installs or remote setup.

## Start with an idea

Choose `game`, `web`, `cli`, `infra` or `general`. Use a new directory under an existing
parent on macOS or Linux with a POSIX shell and Git 2.28+.

```sh
./start cli ../bundle-size
cd ../bundle-size
./flow
```

Open that folder in your coding assistant. For **discovery only**, try this.

> Read AGENTS.md. I want to know how large my release bundle will be before uploading
> it. Help me define the first version and recommend a setup. Stop before editing files.

A useful question is “If one file is missing, should the command still print a total?”
The answer changes the acceptance test. The agent can choose routine tools itself.

For **implementation**, add your decisions and ask the agent to build.

> Build it as a local CLI. Accept paths containing spaces. For any missing file,
> exit unsuccessfully without printing a partial total. Leave directories out.
> Configure the project, verify the first release and keep the work local.

The agent replaces the README's Discovery section with the brief, records precise scenarios
in OpenSpec and tests the documented setup from a clean copy. Later, `./flow` lists active
changes. It only reads files. The conversation and engineering decisions happen in the agent.

## Protect the laptop

Prefer a disposable development container for package installs, tools, builds and tests.
Use a trusted pinned image, a non-root user and a project-only workspace. Keep credentials,
SSH forwarding and the Docker socket out. Limit network access. A writable mount lets
software change host files. For unfamiliar packages, use a throwaway copy without host
mounts and inspect the diff before copying changes back.

Native tools such as Xcode may need the host. Document the exception and keep it narrow.
Prefer a specific device or capability over full privilege. For privileged or untrusted
work, use an isolated disposable VM after confirming scope. See [Docker privileges](https://docs.docker.com/reference/cli/docker/container/run/#privileged).

## Configure once

The agent chooses a minimal environment, pins the tools, locks dependencies and documents
setup, run and format commands. It replaces three placeholders in [check](template/check).
Each placeholder fails until configured.

| Function | Responsibility |
| --- | --- |
| `strict_lint` | Read-only formatting and zero-warning lint. Respect [EditorConfig](template/.editorconfig). |
| `strict_build` | Strict compilation, type checks or schema validation. Fail on first-party warnings. |
| `project_tests` | Exercise both the success and failure examples. Check output and exit status for a CLI. |

**Optional hook.** Append `--hook` to `./start` for Git's staged whitespace and conflict
checks. Existing hook setups take precedence. It runs no project tools and edits nothing.

## Daily workflow

| Command | When to use it |
| --- | --- |
| `./check style` | Quick formatting and lint feedback without building |
| `./check` | Every change, including style, strict build, tests and available OpenSpec validation |
| `./check security` | Dependency, build or infrastructure changes and non-container releases |
| `./check image PATH.tar` | Each final container archive, including source checks and SBOM generation |
| `./check sbom PATH.cdx.json` | Reassess an older release inventory independently |

Small fixes stop at verification. For planned work use one [OpenSpec](https://github.com/Fission-AI/OpenSpec)
change and one `tasks.md`. The [flow command](template/flow) reads the checklist. If the
CLI is unavailable, review the Markdown manually and report the gap.

```sh
./flow bundle-size
# Only if review found a blocker, record the batch before repairing it.
./flow bundle-size fix "Partial total when the second file is missing"
# After repair and review, report the observed result.
./flow bundle-size ready "R1 missing file exits nonzero with empty stdout"
```

Keep `review.md` in Git. [Resume](template/.agents/skills/resume-work/SKILL.md) without
counting the same round twice. [Review](template/.agents/skills/adversarial-review/SKILL.md)
all recorded findings. Allow two fix rounds, then escalate unresolved blockers.
Append `security` or `image PATH.tar` to `ready` when needed. A pass never pushes or deploys.

## When a mistake repeats

Compare the causes before adding process. If different fixes keep printing partial totals,
test for empty stdout on a missing file and prove the test catches the failure. Use a short
rule for a judgment call or refine a skill for a repeated procedure. Keep the improvement
in the project. Propose a template change only when it would help other projects too.

## Release checks

Use a [verified Trivy release](https://trivy.dev/docs/latest/getting-started/installation/).
Keep scan databases current and check coverage. Database downloads may need network access.
Scans block on detected secrets and High or Critical vulnerabilities or misconfigurations.
Resolve scan errors and review unsupported dependencies separately.

For a local Docker image targeting Linux x86-64, use Docker API 1.48+ to export that platform.

```sh
mkdir -p .artifacts
docker image save --platform linux/amd64 -o .artifacts/app.tar my-app:1.0
./check image .artifacts/app.tar
```

Keep the CycloneDX inventory at `.artifacts/<archive-sha256>.cdx.json` with the release,
outside Git. Record the platform and registry digest separately. Rescan each rebuild.
For GitOps targets, confirm the environment and rollback plan before pushing.
