# A project starter for one builder and a fresh reviewer

Describe what you want once. The builder owns discovery, implementation,
testing and documentation. A second Codex session checks substantial changes
against your requirements. Small fixes skip the planning and review overhead.

## Start on Apple Silicon

Install [Microsandbox](https://docs.microsandbox.dev/cli/overview) once if
needed. Keep this launcher outside directories shared with other VMs.

```sh
brew install superradcompany/tap/microsandbox
msb doctor
./dev new hello
```

Inside Linux, set your Git name and email if you want local commits. Use
`git config --local user.name` and `git config --local user.email` with your
chosen values. Run `codex login --device-auth`, then `codex`. Try this request.

> Build a CLI that totals file sizes. Accept paths with spaces. If any file is
> missing, exit unsuccessfully without printing a partial total. Test both
> cases, review the result and document how to run it.

| From the Mac | Result |
| --- | --- |
| `./dev new hello` | Fresh Git repo with the workflow in `/work` |
| `./dev new api OWNER/REPO` | Clone an existing GitHub repo without changing its files |
| `./dev open hello` | Enter the VM, starting it temporarily if stopped |
| `./dev stop hello` | Shut down and keep the disk |
| `./dev destroy hello` | Delete a stopped VM after confirming its full name |

Reserve the `starter-` VM prefix for this launcher. Exit Bash with `exit`.
A newly created VM stays running until stopped. On setup failure, use `open`
to inspect it. Back up work and revoke guest credentials before deletion.

## The workflow travels with the project

The [working agreement](template/AGENTS.md) is the entry point. Commit the
generated files with the first change. To adopt the workflow in an existing
clone, ask the agent to read `/opt/starter/template/AGENTS.md` and integrate
the useful parts while preserving existing instructions and checks. To start
in another Linux guest, run `./start NEW_DIRECTORY` from this starter.

- **Small fix.** Reproduce the problem, add a regression test and run `./check`.
  It deliberately fails until the builder connects real project checks.
- **Feature or risky change.** Use [OpenSpec](https://openspec.dev/docs)
  on demand. Keep one plan and concrete examples. Record the starting SHA,
  implement in small commits, exercise the real interface and update docs.
- **Independent review.** From a clean candidate, the builder runs
  `./review BASE_SHA "requirements and spec path"`. Use `ROOT` for the
  first change in a new repo. The reviewer gets a fresh read-only Codex
  session. It inspects the full change. Only a PASS for the same SHA succeeds.
  Fix confirmed blockers and rerun. Review uses a separate model call.
- **Handoff.** Record the last result, gaps and next step. A new session can
  continue from Git and the active tasks. Ask separately before publishing.

Run `./test` inside a development guest to exercise the starter using real
temporary repos and a stand-in reviewer. It needs Git and standard shell tools.

## Boundaries and signing

One local VM per project uses 4 CPUs, 6 GiB RAM and a 40 GiB private disk.
The launcher copies seven named starter files once. No shared Mac folders,
SSH agent, host sockets or published ports. The [runtime network policy](https://docs.microsandbox.dev/networking/overview)
limits egress to public internet and DNS. Public services you operate are still
reachable. Keep terminal clipboard escape sequences disabled.

Treat guest root and everything it can read as disposable. Use test secrets and
an expiring GitHub token limited to one repo, with write access only for pushes.
Use Git's password prompt. Never put tokens in URLs or forward a personal key.
Leave everyday commits unsigned unless repository rules require signatures.
For release provenance, sign the reviewed tag from a trusted environment.
