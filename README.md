# From idea to project

Brainstorm in a separate Linux VM. Give the builder just the product brief you
approve. Each development VM gets a private Git checkout and a unique GitHub
deploy key. No project tools, source directories or private keys are shared
with the Mac.

## First run on Apple Silicon

Keep this folder outside other VM shares. From here, install the
[Microsandbox CLI](https://docs.microsandbox.dev/cli/overview) once if needed.

```sh
brew install superradcompany/tap/microsandbox
msb doctor
./dev idea
```

Sign in to Codex by device code when prompted. Each VM has its own login.
Start with a rough problem. The [ideation guide](idea.md) helps you narrow
the audience, first useful feature, name and project slug. It asks for approval
before saving a short `BRIEF.md`. Exit Codex and inspect it before proceeding.

```sh
./dev brief
./dev new orbit --from draft
./dev code orbit
```

Replace `orbit` with the chosen slug. The builder starts in a fresh chat.
The draft VM retains the brainstorming session and `NOTES.md`. The only
handoff is the current brief, limited to 8 KiB. No code starts during `new`.

- Run `./dev idea` again to continue the default draft. Use `./dev idea garden`
  for a separate brainstorm, then `./dev brief garden` and `--from garden`.
- Use `./dev new orbit` to skip ideation. Project and draft names must differ.
- The Mac folder `~/Projects/orbit/` contains `github.pub` and the optional
  brief snapshot. Set `PROJECT_HOME` to change the parent. There is no live sync.
- The actual project is in `/work` inside Linux. Use `./dev open orbit` for a
  shell. Configure your Git name and email there before committing. Keep your
  personal SSH key on the Mac. Ordinary commits are unsigned by default.

## Connect one GitHub repository

For a project already created locally, create an empty GitHub repository
without a README or license, then run the first command. For an existing
repository use the second command with a fresh project name instead.

```sh
./dev connect orbit OWNER/REPO
./dev new existing OWNER/REPO
```

The CLI prints a public key and the repository's settings link. In GitHub,
choose **Deploy keys → Add deploy key**. Paste the key and enable **Allow write
access** only if you want the agent to push. Return to the terminal and press
Enter. The CLI verifies SSH read access. It never pushes or registers credentials
on your behalf. Retry with `./dev connect NAME OWNER/REPO` using the same key.
Use `./dev key NAME | pbcopy` to copy only the public key.

A populated repo is cloned unchanged into a fresh VM. An empty repo gets the
starter workflow. The CLI refuses to overwrite an existing folder or replace a
different origin. Review the [GitHub host key](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)
if SSH reports a mismatch. Do not bypass the check.

## How the builder works

- The [working agreement](template/AGENTS.md) guides one builder. Small fixes
  get focused regression tests. Features and risky changes use OpenSpec.
- `./check` fails until the builder connects real project checks. For planned
  changes, `./review BASE_SHA "requirements and spec path"` starts a fresh
  read-only Codex review. Use `ROOT` for the first change. A pass applies only
  to the reviewed SHA. The builder asks before pushing or deploying.
- For existing projects, ask the agent to adapt `/opt/starter/template` while
  preserving local rules. In another Linux guest, use `./start NEW_DIRECTORY`
  from the starter. Run `./test` for the offline workflow smoke test.

## Stop, recover or retire a VM

`./dev stop NAME` keeps the disk. `./dev open NAME` can enter a stopped VM
temporarily. Use the same commands with `draft` for ideation. If setup failed,
inspect the VM with `open` before retrying. Reserve `starter-` VM names for
this launcher. Back up work outside the VM before deleting it. The Mac folder
contains no backup of your source. Revoke the deploy key in GitHub and sign
out of Codex before running `./dev stop NAME` and `./dev destroy NAME`.
Destruction requires typing the full VM name. It keeps the Mac folder.

Development uses 4 CPUs, 6 GiB RAM and a 40 GiB disk. Drafts get 2 GiB and 8 GiB.
The [host network policy](https://docs.microsandbox.dev/networking/overview)
allows public internet and DNS, blocks private networks and disables published
ports. No host mounts or SSH forwarding. Disable terminal clipboard escape
sequences. Guest root can read and transmit anything in the VM, including its
deploy key. Keep production credentials out. Deploy keys do not expire on their own.
