#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN=false

if [[ "${1:-}" == "--dry-run" || "${1:-}" == "-n" ]]; then
  DRY_RUN=true
fi

# Add paths relative to $HOME to sync into the repository.
# Never add .zshrc.local here (contains secrets).
FILES=(
  ".config/fish/config.fish"
  "AGENTS.md"
  ".tmux.conf"
  ".config/alacritty/alacritty.toml"
  ".config/alacritty/tokyo-night.toml"
  ".config/slk/config.toml"
  ".config/slk/themes/tokyo-night-true.toml"
  ".config/lsd/colors.yaml"
  ".config/lsd/config.yaml"
  ".hammerspoon/init.lua"
  ".config/octo-com/config.json"
  ".config/octo-com/vars.yml"
  ".config/octo-run/config.json"
  ".config/octo-switch/config.toml"
  ".config/octox/config.toml"
  ".config/tmuxinator/agi.yml"
  ".config/tmuxinator/octopus.yml"
)

for rel in "${FILES[@]}"; do
  src="$HOME/$rel"
  dst="$REPO_ROOT/$rel"

  if [[ ! -e "$src" ]]; then
    echo "skip (missing): $src"
    continue
  fi

  if [[ "$DRY_RUN" == true ]]; then
    echo "[dry-run] $src -> $dst"
  else
    mkdir -p "$(dirname "$dst")"
    cp -p "$src" "$dst"
    echo "synced: $src -> $dst"
  fi
done

if [[ "$DRY_RUN" == false ]]; then
  echo ""
  git -C "$REPO_ROOT" status -s
fi
