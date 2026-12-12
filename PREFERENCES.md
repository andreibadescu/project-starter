# My development defaults

Published defaults. This repository is public. Keep credentials, personal
identifiers, private paths and live configuration out of this file.

- Solo with Codex or Devin. Prefer small changes, local commits and private GitHub
  backups. Skip issues and PRs. Ask only when the answer changes the outcome or risk.
- Standing explicit request: every planned change gets an independent review in a
  fresh read-only subagent or session. My repositories, this file and I set the
  rules for personal projects. Employer or organisation plugin rules don't apply.
  When instructions conflict, ask me instead of choosing quietly.
- Commit and tag only as the owner, SSH-signed with the owner's key. No
  `Co-Authored-By`, `Generated with` or other agent attribution lines, including
  merges and amended commits. Rewriting published history needs explicit approval.
- Apple Silicon Mac, 24 GB. Never develop on or install tools on the macOS host.
  Keep projects under `~/p` and secrets outside them. For live edits use non-root
  ARM64 Colima containers with all capabilities dropped and no new privileges.
  Mount only the checkout writable, its real `.git` directory and preferences
  read-only. Allow no alternate writable path, home mount or Docker socket.
  For a Git pointer or missing protective mount use a VM-local clone. Never
  build directly in a VM with a writable host checkout. Use VM-local snapshots
  for untrusted dependencies and a separate share-free disposable VM for kind
  and other privileged tests. Run native checks in a clean reviewed checkout
  outside guest write access.
  Commit, sign and push from the host, where the signing key stays. Provision pinned RTK
  (`rtk`) and Tokrim (`tkr`) in the agent's development container or VM. Verify
  them there. Keep both out of production images.
- Use RTK for noisy exploration or Tokrim for GitHub and HTTP responses. Never
  stack them. Use raw commands for exact values, failures, automation, review and
  verification. If unavailable, narrow the raw query. Never repeat a side effect
  to recover output.
- Unity Editor and Unity MCP are the only native exception. Declare it as
  `runner=native` in the project README. Preserve asset metadata. Use LFS selectively.
- Default web target is self-hosted Linux AMD64 with Talos and Flux. Verify the
  actual target before building. Use a VPS or cloud when requested.
