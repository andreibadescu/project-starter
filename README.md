# Personal project starter

Keep this starter in a private repository. Edit [PREFERENCES.md](PREFERENCES.md)
once to change the defaults for all linked projects. No credentials belong here.

## Start

From this folder on the Mac, choose `game`, `web`, `cli`, `infra` or `general`.
Use a new folder under an existing parent.

```sh
./start --help
./start cli ~/p/bundle-size
```

Open the new folder in Codex or Devin and describe the idea. For example, try this.

> Read AGENTS.md. Build a CLI that totals file sizes before upload. Accept paths
> with spaces. If any file is missing, exit unsuccessfully without a partial total.
> Exclude directories. Configure and verify the project locally.

The starter creates fresh Git history on `main`. It installs no tools and sets no
remote. Creation and relinking install a Git-only pre-commit hook by default.
It checks tracked files against project ignores and staged changes for whitespace
and conflict markers. Existing hooks take precedence. Append `--no-hook` to skip
installation for this invocation. The old `--hook` flag still works.

## Preferences, backup and restore

Each project stores only a path to the starter in local Git configuration.
Its [working agreement](template/AGENTS.md) tells the agent to read the profile
when available. Remote agents without access to the starter use the project's
tracked instructions. Reconnect trusted clones with the command below.

- **Back up the starter.** Commit changes to PREFERENCES.md here. Push this
  repository to a private GitHub origin, separately from the projects it creates.
- **Back up each project.** Check staged content and outgoing history for secrets,
  author details and private paths. Verify the exact push URL, GitHub owner and
  private visibility. Keep deployment branches watched by Flux separate.
- **Restore.** Clone the starter and project. From the starter run
  `./start --link ~/p/bundle-size`. Repeat after moving the starter.
  Linking changes local settings only. For projects older than v0.9, also copy the
  preference lookup paragraph from the starter's AGENTS.md. Back up credentials,
  local state and databases separately.

If you unpacked a ZIP, initialize the starter folder once with `git init -b main`.
Stage `git add .gitignore README.md PREFERENCES.md start check template`, inspect
`git diff --cached` and commit. Skip initialization in an existing Git checkout.

For a new private backup with GitHub CLI, run these from the repo being backed up.
Replace OWNER/REPO and inspect the results before any push.

```sh
gh repo create OWNER/REPO --private --source=. --remote=origin
git remote get-url --push --all origin
gh repo view OWNER/REPO --json nameWithOwner,visibility
```

Once verified, use `git push -u origin main` for the first backup and `git push` for
later checkpoints. Push other branches and tags explicitly. Test a fresh clone.

**For public releases**, keep the private history private. Export reviewed files
to a new repo, set a public-safe Git identity before committing, inspect the staged
content and test a fresh clone. Never publish this starter archive as the project.

## Configure and verify

- Pick a trusted preloaded Docker image with sh, tar, toolchain and locked dependencies.
  Set `runner` in [check](template/check) to `name@sha256:digest`. It streams a
  disposable offline copy with no host mounts. Inspect inputs for secrets. Git, the
  wrapper and scanners run on the host. For Unity, document `runner=native`.
- Fill the three required commands in [quality](template/quality) after choosing the
  stack. Checks fail until configured. Document setup and a working example.
- Keep Unity at the repo root or in `Game/`. Adjust ignore paths before importing a
  different layout. Generate private Talos files under `.local/`. The infrastructure
  profile ignores `secrets.yaml`. Name encrypted Flux manifests `secrets.sops.yaml`.
- Keep private inputs outside the tree or under ignored `.local/`. Inspect ignores
  before the first commit. Narrow rules deliberately for legitimate source files.
  Set a project-specific `.dockerignore` before building. Never rely on filenames
  alone to find secrets.

For small fixes, finish with the applicable `./check` mode in the project README.
For planned work, use one OpenSpec change and put observations in `tasks.md`.

```md
- [x] Reject missing paths before printing the total

## Evidence

- PASS | Missing file | one missing path | exit 1, empty stdout
```

Review the full diff. For a confirmed blocker add `- [ ] R1 Handle unreadable files`.
Repair, retest, mark it complete, add R1 evidence and re-review the new commit.
Escalate repeated failures or blockers left after R2. Run `./flow NAME ready REVIEWED_SHA`
with the full passing commit ID. It includes `./check`. Append `security` or
`image PATH.tar` as applicable. A pass never authorizes publishing or deploying.

For releases, repeat documented setup and verification in a fresh checkout. Build
each target from the reviewed commit. Record its ID, platform, archive SHA-256,
CycloneDX inventory and registry digest together. The scan verifies the supplied
archive. It cannot prove which commit built it. Confirm the deployment separately.
