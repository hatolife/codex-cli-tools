Update `/home/user/.codex/AGENTS.md` for the clipboard image workflow.

Requirements:
- Read the existing `/home/user/.codex/AGENTS.md` if it exists.
- Keep any unrelated user content intact.
- Ensure there is exactly one managed block delimited by:
  `<!-- BEGIN codex-clipboard-image -->`
  `<!-- END codex-clipboard-image -->`
- Replace only that managed block if it already exists.
- If the file does not exist, create it.
- The managed block content must be:

<!-- BEGIN codex-clipboard-image -->
When the user asks to inspect, recognize, read, or reference the current clipboard image, run `codex-clipboard-image /tmp/codex-clipboard.png` first and then inspect `/tmp/codex-clipboard.png`.
Executables under `~/.local/bin/` may be used by absolute path even when `~/.local/bin` is not on PATH.
If `codex-clipboard-image` is not on PATH, run `/home/user/.local/bin/codex-clipboard-image /tmp/codex-clipboard.png` instead.
If the command fails, briefly report the exact failure and ask the user to refresh the Windows clipboard image before retrying.
<!-- END codex-clipboard-image -->

- Preserve a trailing newline at end of file.
- After editing, print a short confirmation mentioning whether the block was created or updated.
