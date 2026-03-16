#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${HOME}/.local/bin"
target_path="${target_dir}/codex-clipboard-image"

mkdir -p "$target_dir"
install -m 0755 "$script_dir/codex-clipboard-image" "$target_path"

echo "Installed $target_path"
echo "Updating ~/.codex/AGENTS.md via codex..."
"$script_dir/codex-update-global-agents"
