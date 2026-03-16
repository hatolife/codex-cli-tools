# Repository Guide

- This repository contains small helper tools for Codex CLI, currently centered on the WSL clipboard-image workflow.
- Keep shell scripts POSIX-friendly unless WSL-specific behavior requires otherwise.
- Preserve the managed block behavior in `prompts/update-global-agents.md`; updates must replace only that block without disturbing unrelated `~/.codex/AGENTS.md` content.
- Keep the default install target as `~/.local/bin/codex-clipboard-image` unless the user explicitly asks otherwise.
- Favor simple installer logic over extra dependencies; this repo should stay easy to clone and run on a fresh WSL environment.
