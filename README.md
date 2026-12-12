# Project starter

A local Git template for one developer and a coding agent. Start with the short
[working agreement](template/AGENTS.md). Read the scripts when you need to change them.

## Create a project

Use a POSIX shell and Git 2.28+ on macOS or Linux. Choose `game`, `web`, `cli`,
`infra` or `general`. Each gives you a different first verification exercise.

```sh
./start cli ../bundle-size
cd ../bundle-size
```

The parent must exist and the destination must be new. No remote, dependency install
or container starts automatically. Open the new folder as the project root and try this.

> Read AGENTS.md. Build a CLI that sums file sizes. Accept paths containing spaces.
> A missing file must fail without a partial total. Configure the checks, verify the
> behavior and update the README. Keep all work local.

## Protect the laptop

Prefer a disposable development container for package installs, tools, builds and tests.
Use a trusted pinned image, a non-root user and a project-only workspace. Keep credentials,
SSH forwarding and the Docker socket out. Limit network access. A writable mount lets
software change host files. For unfamiliar packages, use a throwaway copy without host
mounts and inspect the diff before copying changes back.

Native tools such as Xcode may need the host. Document the exception and keep it narrow.
Prefer a specific device or capability over full privilege. For privileged or untrusted
work, use an isolated disposable VM after confirming scope. See [Docker privileges](https://docs.docker.com/reference/cli/docker/container/run/#privileged).

## Configure checks once

Edit three functions at the top of the generated [check script](template/check).
Unconfigured checks fail. Pin tools and keep their settings in Git.

| Function | Set up |
| --- | --- |
| `strict_lint` | Read-only formatting and zero-warning lint. One tool can cover both. |
| `strict_build` | Strict compilation, type checks or schema validation. Fail on first-party warnings. |
| `project_tests` | Check observable behavior, including failure cases. |

[EditorConfig](template/.editorconfig) sets UTF-8, LF, final newlines and whitespace defaults.
Use the stack's formatter for source, docs and configuration where supported. Document its
write command and format only intended files. For example, on a Mac with Swift 6, run
`xcrun swift-format format --in-place main.swift` to edit and use
`xcrun swift-format lint --strict main.swift` in `strict_lint` to verify.

**Optional Git hook.** Add `--hook` to `./start` for a new repository. It runs only
`git diff --cached --check` to catch whitespace errors and conflict markers in staged
changes. It never edits or stages files. Existing hook setups take precedence. The hook
is local to this clone and can be bypassed. Run project tools in the development environment.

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
