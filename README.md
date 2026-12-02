# 🦸‍♂️ super-dotfiles

A speed-first, modal-optimized bootstrap for your macOS zsh, tmux, and Helix setup. This repository provides a lean, low-latency foundation that you can customize and make your own.

## Purpose

This repository is designed to help you bootstrap a fast, responsive development environment on macOS. Every tool is chosen for minimal startup overhead and maximum responsiveness:

- **Speed-first toolchain** - Helix (`hx`), Alacritty, `prmt`, `sheldon`, and `mise` replace heavier alternatives (Neovim, Starship, Antigen, rbenv/nvm)
- **Minimal, mnemonic aliases** - Easy to remember and type
- **Modal-optimized workflow** - Consistent vim-style navigation across Helix, zsh, tmux, and fzf
- **Ergonomic key remappings** - Optimized for comfort and efficiency
- **Customizable foundation** - Designed to be extended and personalized

The goal is to give you a solid, snappy starting point that you can build upon, not a one-size-fits-all solution.

## Speed-First, Modal-Optimized Design

Everything in this setup is designed for instant startup and zero-lag modal editing:

- **Helix (`hx`) as the default editor** - Native, fast modal editor with `vi`, `vim`, and `nv` aliased to `hx`
- **Alacritty terminal** - GPU-accelerated terminal emulator with Tokyo Night theme
- **`prmt` prompt** - Lightweight, ultra-fast Zsh prompt (replaces Starship)
- **`sheldon` + `mise`** - Fast Zsh plugin loading and polyglot version management
- **Vim-style tmux navigation** - `Ctrl+H/J/K/L` for seamless pane/window navigation
- **FZF integration** - File finding and history search with vim-like keybindings

## Ergonomic Key Remappings

This setup includes several key remappings for better ergonomics:

### Caps Lock → Control
The most important remapping for comfort. With so many `Ctrl` key combinations in this setup, having Control on the home row makes everything more accessible.

### Tmux Prefix: Ctrl+B → Ctrl+A
The standard tmux prefix (`Ctrl+B`) is remapped to `Ctrl+A` for easier reach and better compatibility with the Caps Lock → Control remapping.

These remappings work together to create a more comfortable and efficient workflow, especially for the many tmux navigation shortcuts (`Ctrl+H/J/K/L`).

## Shortcuts and Key Combinations

### Zsh Aliases
- `short` - Display zshrc content
- `ae` - Edit zshrc with Helix (`hx`)
- `ar` - Reload zshrc
- `cat` - Use bat instead of cat (no paging)
- `la` - List all files with lsd
- `cls` - Clear screen
- `find_large_files` - Find and sort large files
- `vi`, `vim`, `nv` - All open Helix (`hx`)
- `gco` - Git checkout
- `gcam` - Git commit all modified
- `gpu` - Git push
- `gs` - Git status
- `tk` - Edit tmux config with Helix (`hx`)
- `ta` - Attach to tmux session
- `tko` - Kill tmux server
- `mux` - Tmuxinator
- `rshell` - Restart shell

### Zsh Key Bindings
- `Ctrl+R` - FZF history search (works in both insert and command mode)
- `fbat` - FZF file selection with bat preview

### Tmux Key Bindings
- `Ctrl+A` - Prefix key (instead of Ctrl+B)
- `Ctrl+A` (double tap) - Send prefix to application
- `Ctrl+A` + `Ctrl+A` - Switch to last window
- `v` or `Ctrl+V` - Split window vertically (50% width)
- `s` or `Ctrl+S` - Split window horizontally (50% height)
- `H`, `J`, `K`, `L` - Resize panes (5 units in respective directions)
- `e` - Enable pane synchronization
- `E` - Disable pane synchronization
- `c` - Create new window in current directory
- `r` - Reload tmux config
- `Ctrl+D` - Detach client

### Helix Configuration
Helix (`.config/helix/config.toml`) is configured with the `tokyonight` theme, system clipboard (`default-yank-register = "+"`), cursor shapes per mode, and Vim-style muscle-memory bindings:
- `0` / `$` - Line start / line end
- `{` / `}` - Previous / next paragraph
- `%` - Match brackets
- `D` / `Y` - Delete / yank to line end
- `dd` / `yy` - Line-wise delete / yank
- `p` / `P` - Paste without leaving pasted text selected
- `gcc` (normal) / `gc` (select) - Toggle comments
- `\uE000`–`\uE003` - Jump view left/down/up/right (tmux-compatible)

### FZF Configuration
- `Ctrl+T` - File finder with bat preview
- `Ctrl+R` - History search
- `Ctrl+C` - Cancel fzf (cleared to do nothing)

### FZF Options
- Uses tmux popup layout
- Reverse layout with top border
- File preview with bat showing 3 lines above cursor

## Setting Up Ergonomics

### Remap Caps Lock to Control (macOS)
This setup is designed around the Caps Lock → Control remapping. To get the full ergonomic benefits:

- Open **System Settings** 
- Go to **Keyboard** → **Keyboard Shortcuts**
- Click **Modifier Keys...** (bottom right)
- Select your keyboard from the dropdown
- Change **Caps Lock** to **Control**
- Click **OK**

This remapping is essential for comfortable use of the many `Ctrl` key combinations, especially tmux navigation (`Ctrl+H/J/K/L`).

### Customize to Your Preferences
Remember, this is your setup. Feel free to:
- Modify aliases to match your workflow
- Adjust tmux keybindings to your liking
- Add your own custom functions and shortcuts
- Remove features you don't use

The goal is to create a setup that feels natural and efficient for your specific needs.

## Installation

### 1. Install super-dotfiles
Run the installation script to set up all configuration files:

```bash
./scripts/install.sh
```

The script will:
- Create a `~/.backups` directory if it doesn't exist
- Backup existing configuration files to `~/.backups` with timestamps
- Install all configuration files to your home directory
- Check for required dependencies

If you modify `~/.config/sheldon/plugins.toml`, run `sheldon lock --update` to update the plugin lockfile.

### Hammerspoon Configuration
For Alacritty terminal toggle functionality, install Hammerspoon via Homebrew. The installation script will install `.hammerspoon/init.lua` with the following configuration:

```lua
hs.hotkey.bind({"ctrl"}, "`", function()
  local alacritty = hs.application.find("Alacritty")
  if alacritty and alacritty:isFrontmost() then
    alacritty:hide()
  else
    hs.application.launchOrFocus("Alacritty")
  end
end)
```

This enables `Ctrl+`` to toggle the Alacritty terminal window.

## Updating

To update your configuration files, simply run the installation script again:

```bash
./scripts/install.sh
```

The script will automatically:
- Create backups of any existing files before overwriting them
- Install the latest versions from the project
- Store all backups in `~/.backups` with timestamps

## Dependencies

The configuration files work best with these tools installed:
- Homebrew
- helix (`hx`)
- tmux
- bat
- lsd
- fzf
- prmt
- zoxide
- mise
- sheldon
- slk
- tmux-mem-cpu-load
- alacritty (terminal emulator)

## Configuration Files

### Home Directory
- `.zshrc` - Zsh configuration with sheldon, mise, prmt, zoxide, and aliases
- `.tmux.conf` - Tmux configuration with custom keybindings and status bar
- `.fzf.zsh` - FZF configuration for zsh integration
- `AGENTS.md` - Agent instructions for shell configuration boundaries

### .config Directory
- `.config/alacritty/alacritty.toml` - Alacritty terminal configuration
- `.config/alacritty/tokyo-night.toml` - Alacritty Tokyo Night theme
- `.config/helix/config.toml` - Helix editor configuration
- `.config/sheldon/plugins.toml` - Sheldon Zsh plugin configuration
- `.config/slk/config.toml` - Slk configuration
- `.config/slk/themes/tokyo-night-true.toml` - Slk Tokyo Night True theme
- `.hammerspoon/init.lua` - Hammerspoon configuration for toggling Alacritty
- `.config/bat/config` - Bat (better cat) configuration
- `.config/lsd/config.yaml` - LSD (better ls) configuration

## Applying Changes

After installation or updates:
- **zsh**: Run `source ~/.zshrc` or restart your terminal
- **tmux**: Run `tmux source-file ~/.tmux.conf` or restart tmux
- **helix**: Changes apply on next `hx` launch (or `:config-reload`)
- **fzf**: Changes apply on next terminal session
- **bat**: Changes apply immediately
- **alacritty**: Restart Alacritty terminal (or reload config automatically)
- **lsd**: Changes apply immediately

## Downsync

To copy live configuration changes from `$HOME` back into this repository (skipping `~/.zshrc.local` secrets):

```bash
# Preview changes
./scripts/downsync.sh --dry-run

# Sync files into the repo
./scripts/downsync.sh
```

Edit the `FILES` array in `scripts/downsync.sh` to add or remove tracked paths (relative to `$HOME`).
