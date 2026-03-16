#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${HOME}/.local/bin"
target_path="${target_dir}/codex-clipboard-image"

mkdir -p "$target_dir"
install -m 0755 "$script_dir/codex-clipboard-image" "$target_path"

printf 'Installed %s\n' "$target_path"
printf 'Ensure %s is on PATH in WSL shells.\n' "$target_dir"
