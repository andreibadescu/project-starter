# Project starter

Create a local Git project from an idea. Use macOS or Linux with Git 2.28+ and
a POSIX shell. Choose a new directory under an existing parent.

```sh
./start cli ../bundle-size
cd ../bundle-size
```

Open that folder in your coding assistant. The README contains the discovery questions.

> Read AGENTS.md. Build a CLI that totals file sizes before upload. Accept paths
> with spaces. If any file is missing, exit unsuccessfully without a partial total.
> Exclude directories. Configure and verify the project locally.

Choose `game` for Unity, `web` for apps, `cli` for tools, `infra` for infrastructure
or `general`. Each gets three discovery questions and a practical acceptance check.
Append `--hook` for staged whitespace and conflict checks in this clone only.
Existing hooks take precedence. No tools are installed and no remote is created.

## Configure once

The agent follows [AGENTS.md](template/AGENTS.md). Set the runner in [check](template/check)
and replace the three failing placeholders in [quality](template/quality) with project
commands. Document the setup and one reproducible demo in the project README.

- **Unity** — Use the native Editor and MCP. Keep asset metadata, Packages and
  ProjectSettings in Git. Review large assets before the first commit.
- **Web and DevOps** — Prefer Docker with Colima on macOS. Match the deployment
  architecture for release builds. Use Compose only when services need each other.
  Test infrastructure against fixtures or a preview. Keep live apply separate.

Record what a clean checkout needs, including supported platforms and tool versions.
Keep your VM settings, Git identity and optional tools like RTK and Tokrim local. Keep verification output unfiltered.

For containers, preload a trusted image with sh, tar, toolchain and locked dependencies.
Set `runner` to its full `name@sha256:digest`. Checks use an offline, disposable copy
with no host mounts. It includes tracked and non-ignored files with exclusions in
[check](template/check). Inspect inputs for secrets. The wrapper, Git and scanners
run on the host. A documented `runner=native` runs the project commands there too.

## Verify work

Use focused tests while iterating. For a small fix finish with `./check` or the
applicable stronger check below. For planned work use one OpenSpec change.
Commit its task list before or with the first implementation commit. For example,
a scenario titled `Missing file` might have this result in `tasks.md`.

```md
- [x] Reject missing paths before printing the total

## Evidence

- PASS | Missing file | ran bundle-size with a missing path | exit 1, empty stdout
```

Use `openspec list` if installed, or open the active change's `tasks.md` directly.
For a confirmed review finding, add a task such as `- [ ] R1 Handle unreadable files`.
Retest, mark it complete, add an evidence row titled R1, commit and re-review.
Escalate repeated failures or blockers left after R2.

After a passing review, run `./flow NAME ready REVIEWED_SHA` with the full commit ID.
It verifies the clean revision, completed tasks and passing evidence, then runs
`./check`. The reviewer judges the observations. No automatic push or deployment.

Append `security` for dependencies, builds, infrastructure or non-image releases.
Use `image PATH.tar` for each final container archive. Trivy blocks detected secrets
and High or Critical vulnerabilities or misconfigurations. Update its databases.
The image check uses jq for basic CycloneDX JSON validation. Keep the inventory
in `.artifacts` with the release. Use `./check sbom PATH.cdx.json` to reassess it.

## Back up to GitHub

Keep local commits small. Review staged files and outgoing history for credentials.
For an empty private GitHub repository, run these once after the first commit.

```sh
git remote add origin git@github.com:OWNER/REPO.git
git push -u origin main
```

Push subsequent checkpoints with `git push`. Push other branches and release tags
explicitly. Verify by cloning into a fresh directory. Back up databases and ignored
state separately. Keep Flux pointed at a separate deployment repo or branch.
