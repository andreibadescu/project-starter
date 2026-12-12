# My development defaults

Private defaults only. Keep credentials, personal identifiers, paths and live
configuration out of this file.

- Solo with Codex or Devin. Prefer small changes, local commits and private GitHub
  backups. Skip issues and PRs. Ask only when the answer changes the outcome or risk.
- Apple Silicon Mac, 24 GB. Prefer ARM64 Docker with Colima. Provision pinned RTK
  (`rtk`) and Tokrim (`tkr`) in the agent's development container or VM. Verify
  them there. Keep both out of production images.
- Use RTK for noisy exploration or Tokrim for GitHub and HTTP responses. Never
  stack them. Use raw commands for exact values, failures, automation, review and
  verification. If unavailable, narrow the raw query. Never repeat a side effect
  to recover output.
- Unity Editor and Unity MCP run natively. Preserve asset metadata. Use LFS selectively.
- Default web target is self-hosted Linux AMD64 with Talos and Flux. Verify the
  actual target before building. Use a VPS or cloud when requested.
