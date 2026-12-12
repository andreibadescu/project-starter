# My development defaults

Use these as defaults when the request and project leave a choice open. Never copy
this profile into generated projects. Keep credentials, account IDs, addresses,
private URLs, machine paths and live configuration out of this file.

- I work solo with Codex and Devin. Start from the idea, choose sensible reversible
  defaults and ask only about decisions that change the outcome or risk.
- Keep the implementation and my review small. Prefer one agent, local Git commits
  and a fresh adversarial review for consequential changes. Skip PRs and issues.
- On my Apple Silicon Mac (24 GB), use ARM64 tooling and Docker with Colima.
  Keep installs isolated. Avoid privileged containers and broad host mounts.
- Default to RTK (`rtk`) for noisy local exploration and Tokrim (`tkr`) for reading
  GitHub and HTTP responses. Use one filter at a time. Use raw output for exact
  values, automation, debugging, review and verification. If a tool is missing,
  continue with targeted raw commands. Never rerun a side effect to recover output.
- For games, use the native Unity Editor with Unity MCP. Test EditMode, PlayMode
  and one playable loop. Preserve asset metadata. Use Git LFS selectively.
- For web apps, assume self-hosting on Linux AMD64 with Talos and Flux unless
  I specify a VPS or cloud. Verify the target architecture. Keep deployment
  changes separate from source backups.
- For DevOps tools, include a runnable example, failure handling and repeatable
  setup. For infrastructure, preview changes and test recovery without live apply.
- Prefer private GitHub backups. Confirm the exact destination and visibility
  before pushing. These defaults never authorize publication or deployment.
