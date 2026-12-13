# From idea to project

One Linux VM for brainstorming. One fresh VM per project. Only the approved
brief crosses over. The Mac keeps a public key and optional brief snapshot in
`~/Projects/NAME/`. Set `PROJECT_HOME` to change the parent. Source lives in
`/work` inside the development VM.

## First run on Apple Silicon

From this directory, install [Microsandbox](https://docs.microsandbox.dev/cli/overview)
once if needed. No Docker daemon or host development toolchain is required.

```sh
brew install superradcompany/tap/microsandbox
msb doctor
./dev idea
```

Sign in to Codex by device code inside each VM. Explore the problem and name,
approve the [brief](idea.md), then exit Codex. Replace `orbit` with your slug.

```sh
./dev brief
./dev new orbit --from draft
./dev code orbit
```

- Resume with `./dev idea`. Use `./dev idea garden` for another idea and
  `--from garden` to import its brief. Notes stay behind. The limit is 8 KiB.
- Skip ideation with `./dev new orbit`. Each `code` starts a fresh chat.
  Use `./dev open orbit` for a shell. Configure your Git name and email there.
  Commits are unsigned by default. Keep your personal key on the Mac.

## Connect GitHub

For a project you already started, create an empty GitHub repo and run
`./dev connect orbit OWNER/REPO`. To clone a populated repo unchanged, use
`./dev new other OWNER/REPO` with a fresh name. The template stays available
in `/opt/starter/template` for deliberate adoption.

Follow the printed link. Add the public key as a [deploy key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/managing-deploy-keys)
and enable **Allow write access** only for pushes. Press Return to check read
access. The CLI never pushes. Retry with `connect` or copy the checked public
key with `./dev key orbit | pbcopy`. Investigate a changed key, conflicting
Git remote or [host fingerprint](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)
before continuing.

## How the agent works

- [One builder](template/AGENTS.md) tests small fixes directly. Features and risky
  changes use OpenSpec. Use worktrees only for independent parallel changes.
- New development VMs try [RTK](https://github.com/rtk-ai/rtk) for local discovery
  and [Tokrim](https://github.com/devxdh/tokrim) for web reads. The installer checks
  pinned releases against their SHA-256 manifests. No hooks or extra GitHub token.
  Missing tools fall back to native commands. Checks and reviews use raw output.
- The builder wires real checks into `./check` before it can pass. Planned work
  gets a fresh read-only `./review BASE_SHA "requirements and spec path"`.
  Use `ROOT` for the first commit. A pass applies only to the reviewed SHA.

## Test and manage VMs

`./test` runs offline with Git, ssh-keygen and simulated Codex and VM commands.
`./dev smoke` provisions a disposable VM, checks Codex startup, generates a
temporary key and exercises both filters. It requires downloads and fails if
either filter is missing. No login, GitHub registration or paid model call.

New VMs stop when the command exits. [Opening a stopped VM](https://docs.microsandbox.dev/cli/sandbox-commands)
starts it temporarily. To share a VM across parallel shells, start it first with
`msb start --local starter-orbit`. Stop it with `./dev stop orbit`. Inspect failed
setup with `./dev open NAME`. Reserve `starter-` VM names for this launcher.

Development gets 4 CPUs, 6 GiB RAM and 40 GiB disk. Drafts get 2 GiB and 8 GiB.
The [network policy](https://docs.microsandbox.dev/networking/overview) allows
public internet and DNS. No host mounts, forwarded SSH agent or published ports.
Disable terminal clipboard escape sequences. Guest root can transmit any guest
secret, including its deploy key. Keep production credentials out.

Before `./dev destroy NAME`, back up your work, revoke the deploy key, sign out
of Codex and stop the VM. Destruction requires typing the full VM name. The
Mac folder remains and contains no source backup.
