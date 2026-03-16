#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${HOME}/.local/bin"
target_path="${target_dir}/codex-clipboard-image"
data_dir="${XDG_DATA_HOME:-$HOME/.local/share}/codex-cli-tools/scripts"

mkdir -p "$target_dir"
mkdir -p "$data_dir"
install -m 0755 "$script_dir/codex-clipboard-image" "$target_path"
install -m 0644 "$script_dir/scripts/save-clipboard-image-wsl.ps1" "$data_dir/save-clipboard-image-wsl.ps1"

echo "Installed $target_path"
echo "Installed $data_dir/save-clipboard-image-wsl.ps1"
echo "Updating ~/.codex/AGENTS.md via codex..."
"$script_dir/codex-update-global-agents"
