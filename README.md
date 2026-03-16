# codex-cli-tools

Small helper tools for Codex CLI environments.

Current tools:
- `codex-clipboard-image`: Save the current Windows clipboard image to a PNG file from WSL.
- `codex-update-global-agents`: Ask Codex to create or update a managed clipboard-image block in `~/.codex/AGENTS.md`.
- `install.sh`: Install the clipboard helper and update global Codex instructions.

## Requirements

- Windows with WSL
- `powershell.exe` available from WSL
- Codex CLI installed and authenticated

## Install

```bash
git clone git@github.com:hatolife/codex-cli-tools.git
cd codex-cli-tools
./install.sh
```

This installs `codex-clipboard-image` to `~/.local/bin`, installs the PowerShell helper to `~/.local/share/codex-cli-tools/scripts/`, and updates `~/.codex/AGENTS.md` through `codex exec`.

## Manual usage

```bash
codex-clipboard-image /tmp/codex-clipboard.png
```

On success, the command prints the saved path.

## Files

- `scripts/save-clipboard-image-wsl.ps1`: PowerShell script that reads the Windows clipboard image and saves it as PNG.
- `prompts/update-global-agents.md`: Prompt used by `codex-update-global-agents`.

## Notes

- The global AGENTS update keeps unrelated `~/.codex/AGENTS.md` content intact and manages only the block delimited by `<!-- BEGIN codex-clipboard-image -->` and `<!-- END codex-clipboard-image -->`.
- Start a new Codex session after installation to ensure the global AGENTS instructions are loaded.
