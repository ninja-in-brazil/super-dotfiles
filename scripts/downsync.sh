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
  ".config/fish/AGENTS.md"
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
  ".config/hunk/config.toml"
  ".config/superfile/config.toml"
  ".config/superfile/hotkeys.toml"
  ".config/superfile/theme/0x96f.toml"
  ".config/superfile/theme/ayu-dark.toml"
  ".config/superfile/theme/blood.toml"
  ".config/superfile/theme/catppuccin-frappe.toml"
  ".config/superfile/theme/catppuccin-latte.toml"
  ".config/superfile/theme/catppuccin-macchiato.toml"
  ".config/superfile/theme/catppuccin-mocha.toml"
  ".config/superfile/theme/dracula.toml"
  ".config/superfile/theme/everforest-dark-hard.toml"
  ".config/superfile/theme/everforest-dark-medium.toml"
  ".config/superfile/theme/gruvbox-dark-hard.toml"
  ".config/superfile/theme/gruvbox.toml"
  ".config/superfile/theme/hacks.toml"
  ".config/superfile/theme/kaolin.toml"
  ".config/superfile/theme/monokai.toml"
  ".config/superfile/theme/nord.toml"
  ".config/superfile/theme/onedark.toml"
  ".config/superfile/theme/poimandres.toml"
  ".config/superfile/theme/rose-pine-dawn.toml"
  ".config/superfile/theme/rose-pine-moon.toml"
  ".config/superfile/theme/rose-pine.toml"
  ".config/superfile/theme/sugarplum.toml"
  ".config/superfile/theme/tokyonight.toml"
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
