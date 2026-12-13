# One project per Linux VM

Use a terminal on an Apple Silicon Mac. The host needs only the
[Microsandbox CLI](https://docs.microsandbox.dev/cli/overview).
Git, Node, Codex and project dependencies live in the guest.

## First project

Install the runtime once if needed, then run these commands from this folder.

```sh
brew install superradcompany/tap/microsandbox
msb doctor
./dev new hello
```

This creates a persistent local VM named `starter-hello` with 4 CPUs, 6 GiB RAM
and a private 40 GiB disk. It opens Bash as root in a fresh Git repo at `/work`.
For an existing GitHub repo, use `./dev new hello OWNER/REPO` instead.
Use a fresh name for each VM. Reserve the `starter-` prefix for this launcher.

In the Linux shell, run `codex login --device-auth`. Complete the sign-in in
your browser, then run `codex`. Ask it to install the tools it needs and run
the tests. Preview web apps with a headless browser in the VM.

## Daily use

| From the Mac | Effect |
| --- | --- |
| `./dev open hello` | Enter the existing VM, starting it temporarily if stopped |
| `./dev stop hello` | Shut down a running VM and keep its disk |
| `./dev destroy hello` | Delete a stopped VM after typing its full name |

Exit Bash with `exit`. A VM created with `new` stays running until stopped.
If setup fails after creation, use `open` to inspect it. Before deletion,
verify your backup, including any data outside Git. Deletion loses local work.

## What crosses the boundary

The launcher passes a setup script and optional repo name once, then terminal
input and output. It shares no Mac folders, SSH agent, host sockets or ports.
Keep clipboard access via terminal escape sequences disabled in your terminal.
The [host network policy](https://docs.microsandbox.dev/networking/overview)
allows public internet and DNS, blocks private networks and host services,
and disables port publishing. Guest root cannot change that policy. Publicly
reachable services remain public, including any you operate.

Treat the VM as disposable. Anything in it, including source code and agent
credentials, can be sent over the internet. Keep production secrets and your
personal signing key out. Use an expiring fine-grained GitHub token for one
repo only, with Contents read access for cloning or write access for pushes.
Enter it at Git's password prompt. Avoid tokens in URLs or shell history.
For a new project, configure Git identity and the remote inside Linux when
needed. Signing is optional. Revoke guest credentials when retiring a VM.

Existing Colima instances and projects are untouched. Keep the launcher in
a trusted directory outside any writable VM shares. Clone existing projects
from GitHub after saving outstanding local changes.
