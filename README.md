# 🦸‍♂️ super-dotfiles

[![macOS](https://img.shields.io/badge/platform-macOS-16161e?style=flat-square&logo=apple&logoColor=c0caf5)](https://www.apple.com/macos/)
[![Rust-Powered](https://img.shields.io/badge/stack-Rust--first-ff9e64?style=flat-square&logo=rust&logoColor=16161e)](https://www.rust-lang.org/)
[![Helix](https://img.shields.io/badge/editor-Helix-7aa2f7?style=flat-square)](https://helix-editor.com/)
[![tmux](https://img.shields.io/badge/multiplexer-tmux-9ece6a?style=flat-square)](https://github.com/tmux/tmux)
[![Tokyo Night](https://img.shields.io/badge/theme-Tokyo%20Night-bb9af7?style=flat-square)](https://github.com/enkia/tokyo-night-vscode-theme)

**Make your Mac feel like a tuned instrument.**

`super-dotfiles` is an opinionated, Rust-first, modal macOS environment engineered for maximum responsiveness and zero bloat. Built and refined over the years around what actually works in daily engineering—stripping away sluggish Electron apps, brittle plugin managers, and window-juggling friction while continuously improving.

---

## Why `super-dotfiles`? (Death to Bloat)

Most dev setups accumulate layers of slow abstractions: Electron apps eating gigabytes of RAM, shell frameworks taking seconds to initialize, and editor configs held together by dozens of fragile plugins.

This setup goes the opposite direction: **minimum bloat, maximum Rust, zero-lag modal control.**

| Layer | Traditional Bloat | Tuned Instrument (`super-dotfiles`) | Why It Wins |
| :--- | :--- | :--- | :--- |
| **Terminal** | Heavy, sluggish terminals | **[Alacritty](https://alacritty.org/)** *(Rust)* | GPU-accelerated, `Buttonless`, `SimpleFullscreen`, `history = 0` (scrollback delegated to `tmux`). |
| **Editor** | Vim / Neovim plugin soup | **[Helix (`hx`)](https://helix-editor.com/)** *(Rust)* | Native tree-sitter & LSP out of the box, easy TOML customization, death of plugin bloat—with Vim muscle-memory bindings included. |
| **Team Chat** | Slack Desktop *(Electron)* | **[`slk`](https://github.com/slk-cli/slk)** *(Rust)* | Native terminal Slack client. Keep your team comms inside `tmux` and kill massive Electron memory & CPU bloat. |
| **Shell & Prompt** | Oh-My-Zsh / Antigen / Sheldon | **[Fish](https://fishshell.com/) (zero plugins) + [`prmt`](https://github.com/3v0k4/prmt) + [`mise`](https://mise.jdx.dev/)** | Built-in autosuggestions, syntax highlighting, completions, and vi-mode out of the box—no plugin manager needed, ultra-lightweight Rust prompt, and unified polyglot version management. |
| **CLI Core** | `cat`, `ls` | **[`bat`](https://github.com/sharkdp/bat), [`lsd`](https://github.com/lsd-rs/lsd)** *(Rust)* | Syntax-highlighted previews and icon-rich listings. |
| **Desktop Context** | Floating macOS windows & `Cmd+Tab` | **Ctrl + ` + [tmux](https://github.com/tmux/tmux)** | Modal computer use: one keystroke summons your entire fullscreen workspace. |

---

## Max DX: Modal Computer Use

Traditional macOS window management forces you to hunt through overlapping windows, Spaces, and `Cmd+Tab` lists. `super-dotfiles` treats your terminal as a **modal operating environment**:

1. **Press Ctrl + `** from anywhere on macOS (powered by [Hammerspoon](https://www.hammerspoon.org/)).
2. **Alacritty** snaps into a borderless, `SimpleFullscreen` workspace—or hides just as fast when you need macOS.
3. **`tmux`** (`prefix Ctrl+A`, `escape-time 0`) becomes your real window manager: each project, repo, or context lives in its own clean session and windows.
4. **Helix, `slk`, and `fish` + `fzf`** all run inside the same zero-latency modal plane—coding, navigating files, and answering Slack without ever touching the mouse or leaving the keyboard.

```mermaid
flowchart LR
    K["Caps Lock (Ctrl) + `"] -->|Hammerspoon Toggle| A["Alacritty (Buttonless Fullscreen)"]
    A --> T["tmux (Prefix: Ctrl+A · escape-time 0)"]
    T --> H["Helix (hx) — Code"]
    T --> S["slk — Team Chat"]
    T --> Z["fish + fzf + prmt — Shell"]
```

---

## Mnemonic App Shortcuts (No Spaces)

Your Mac should feel like a **tuned instrument**, not a pile of overlapping windows. Instead of relying on macOS Spaces or `Cmd+Tab`—which force you to visually scan and remember *where* an app lives—[`.hammerspoon/init.lua`](.hammerspoon/init.lua) binds core applications to direct, muscle-memory `Ctrl + <key>` chords.

Eliminating Spaces whenever possible removes the cognitive load of spatial context switching: one chord summons the exact app you need, instantaneously and deterministically.

Example bindings from [`.hammerspoon/init.lua`](.hammerspoon/init.lua) (customize or add your own):

| Chord | Action |
| :--- | :--- |
| `Ctrl + \`` | Toggle / hide **Alacritty** |
| `Ctrl + 0` | Focus **Google Chrome** |
| `Ctrl + -` | Focus **Antigravity** |
| `Ctrl + 5` | Focus **Gemini** |

---

## Helix Over Vim

Vim and Neovim are legendary, but maintaining a fast, modern IDE experience in them often means babysitting dozens of plugins, Lua configs, and breaking updates.

**Helix (`hx`)** gives you native Rust performance, built-in tree-sitter, and out-of-the-box LSP support in a single clean [`config.toml`](.config/helix/config.toml). To keep your hands happy, `vi`, `vim`, and `nv` are aliased to `hx`, and familiar Vim muscle-memory bindings (`0`, `$`, `{`, `}`, `%`, `D`, `Y`, `dd`, `yy`, `gcc`/`gc`, system clipboard `+`) are preconfigured.

---

## Everything in Tokyo Night

A workspace you live in all day should look sharp. Every layer of the stack is unified under **Tokyo Night** so your eyes never fight mismatched palettes:

- **Alacritty**: [`.config/alacritty/tokyo-night.toml`](.config/alacritty/tokyo-night.toml)
- **Helix**: `theme = "tokyonight"` in [`.config/helix/config.toml`](.config/helix/config.toml)
- **tmux**: Custom Tokyo Night status bar, active pane borders, and copy-mode highlights (`#16161e`, `#7aa2f7`, `#9ece6a`, `#3b4261`) in [`.tmux.conf`](.tmux.conf)
- **fzf**: Matching Tokyo Night hex palette in [`.config/fish/config.fish`](.config/fish/config.fish)
- **slk**: `theme = "Tokyo Night True"` via [`.config/slk/themes/tokyo-night-true.toml`](.config/slk/themes/tokyo-night-true.toml)

---

## Quick Start

### 1. Remap Caps Lock → Control (macOS)
This entire setup is built around having **Control** on the home row. Before anything else:

1. Open **System Settings** → **Keyboard** → **Keyboard Shortcuts...**
2. Click **Modifier Keys...** (bottom right)
3. Select your keyboard and change **Caps Lock** to **Control**
4. Click **OK**

This single change makes `Ctrl + ``, `Ctrl + A` (tmux prefix), and `Ctrl + H/J/K/L` effortless.

### 2. Install `super-dotfiles`
Run the installation script to back up your existing configs and install the dotfiles:

```bash
./scripts/install.sh
```

The script will:
- Create `~/.backups` if it doesn't exist
- Back up existing configuration files to `~/.backups` with timestamps
- Install all configuration files to your home directory
- Check for required dependencies

If you modify `~/.config/sheldon/plugins.toml`, run `sheldon lock --update` to update the plugin lockfile.

### 3. Enable Mnemonic App Shortcuts (Hammerspoon)
Install [Hammerspoon](https://www.hammerspoon.org/) via Homebrew. `./scripts/install.sh` installs [`.hammerspoon/init.lua`](.hammerspoon/init.lua) with the `Ctrl + `` Alacritty toggle and mnemonic `launchOrFocus` bindings:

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

### 4. Updating & Downsync
To pull updates from this repo into `$HOME` (with automatic timestamped backups):

```bash
./scripts/install.sh
```

To copy live configuration changes from `$HOME` back into this repository (skipping `~/.zshrc.local` secrets):

```bash
# Preview changes
./scripts/downsync.sh --dry-run

# Sync files into the repo
./scripts/downsync.sh
```

Edit the `FILES` array in [`scripts/downsync.sh`](scripts/downsync.sh) to add or remove tracked paths (relative to `$HOME`).

---

## Dependencies

The configuration files work best with these tools installed (via Homebrew / Cargo):

- [Homebrew](https://brew.sh/)
- [Alacritty](https://alacritty.org/) — GPU-accelerated terminal emulator
- [Helix (`hx`)](https://helix-editor.com/) — Modal text editor
- [tmux](https://github.com/tmux/tmux) — Terminal multiplexer
- [slk](https://github.com/slk-cli/slk) — Native Rust Slack TUI
- [Hammerspoon](https://www.hammerspoon.org/) — macOS automation (mnemonic app shortcuts & `Ctrl + `` toggle)
- [Fish](https://fishshell.com/) — Friendly interactive shell with built-in autosuggestions, syntax highlighting, completions, and vi-mode (zero plugins)
- [prmt](https://github.com/3v0k4/prmt) — Lightweight Rust prompt
- [mise](https://mise.jdx.dev/) — Polyglot version manager
- [fzf](https://github.com/junegunn/fzf) — Fuzzy finder
- [bat](https://github.com/sharkdp/bat) — `cat` clone with syntax highlighting
- [lsd](https://github.com/lsd-rs/lsd) — Modern `ls` with icons

---

## Shortcuts and Key Combinations

### Fish Aliases
- `short` — Display `~/.config/fish/config.fish` content
- `ae` — Edit `~/.config/fish/config.fish` with Helix (`hx`)
- `ar` — Reload `~/.config/fish/config.fish`
- `cat` — Use `bat --paging=never` instead of `cat`
- `la` — List all files with `lsd -al`
- `cls` — Clear screen
- `find_large_files` — Find and sort large files
- `vi`, `vim`, `nv` — All open Helix (`hx`)
- `gco` — `git checkout`
- `gcam` — `git commit -am`
- `gpu` — `git push`
- `gs` — `git status`
- `tk` — Edit `~/.tmux.conf` with Helix (`hx`)
- `ta` — Attach to tmux session (`tmux a`)
- `tko` — Kill tmux server (`tmux kill-server`)
- `mux` — `tmuxinator`
- `rshell` — Restart login shell (`exec $SHELL -l`)

### Fish Key Bindings
- `Ctrl+R` — FZF history search (works in both insert and command mode)
- `fbat` — FZF file selection with `bat` preview

### Tmux Key Bindings
- `Ctrl+A` — Prefix key (remapped from `Ctrl+B`)
- `Ctrl+A` → `a` — Send prefix to inner application
- `Ctrl+A` → `Ctrl+A` — Switch to last window
- `v` or `Ctrl+V` — Split window vertically (50% width, in current path)
- `s` or `Ctrl+S` — Split window horizontally (50% height, in current path)
- `H`, `J`, `K`, `L` — Resize panes (5 units in respective directions)
- `e` — Enable pane synchronization
- `E` — Disable pane synchronization
- `c` — Create new window in current directory
- `Ctrl+D` — Detach client

### Helix Configuration
Helix ([`.config/helix/config.toml`](.config/helix/config.toml)) is configured with the `tokyonight` theme, system clipboard (`default-yank-register = "+"`), cursor shapes per mode, and Vim-style muscle-memory bindings:
- `0` / `$` — Line start / line end
- `{` / `}` — Previous / next paragraph
- `%` — Match brackets
- `D` / `Y` — Delete / yank to line end
- `dd` / `yy` — Line-wise delete / yank
- `p` / `P` — Paste without leaving pasted text selected
- `gcc` (normal) / `gc` (select) — Toggle comments
- `\uE000`–`\uE003` — Jump view left/down/up/right (mapped from `Ctrl+Shift+H/J/K/L` in Alacritty)

### FZF Configuration & Options
- `Ctrl+T` — File finder with `bat` preview (3 lines above cursor)
- `Ctrl+R` — History search
- `Ctrl+C` — Cancel fzf
- Uses `--tmux --layout reverse --border top` with Tokyo Night colors

---

## Configuration Files

### Home Directory
- [`.zshrc`](.zshrc) — Zsh configuration with `sheldon`, `mise`, `prmt`, `fzf`, and aliases
- [`.tmux.conf`](.tmux.conf) — Tmux configuration with custom keybindings and Tokyo Night status bar
- [`.fzf.zsh`](.fzf.zsh) — FZF configuration for zsh integration
- [`AGENTS.md`](AGENTS.md) — Agent instructions for shell configuration boundaries (`~/.zshrc.local` is reserved for secrets and machine-specific overrides)

### `.config` & `.hammerspoon` Directories
- [`.config/alacritty/alacritty.toml`](.config/alacritty/alacritty.toml) — Alacritty terminal configuration (`SimpleFullscreen`, `Buttonless`)
- [`.config/alacritty/tokyo-night.toml`](.config/alacritty/tokyo-night.toml) — Alacritty Tokyo Night theme
- [`.config/helix/config.toml`](.config/helix/config.toml) — Helix editor configuration
- [`.config/sheldon/plugins.toml`](.config/sheldon/plugins.toml) — Sheldon Zsh plugin configuration
- [`.config/slk/config.toml`](.config/slk/config.toml) — Slk configuration
- [`.config/slk/themes/tokyo-night-true.toml`](.config/slk/themes/tokyo-night-true.toml) — Slk Tokyo Night True theme
- [`.hammerspoon/init.lua`](.hammerspoon/init.lua) — Hammerspoon configuration for mnemonic app shortcuts and `Ctrl + `` Alacritty toggle
- [`.config/bat/config`](.config/bat/config) — Bat configuration
- [`.config/lsd/config.yaml`](.config/lsd/config.yaml) — LSD configuration

---

## Applying Changes

After installation or updates:
- **fish**: Run `source ~/.config/fish/config.fish` (or `ar`) or restart your terminal
- **tmux**: Run `tmux source-file ~/.tmux.conf` or restart tmux
- **helix**: Changes apply on next `hx` launch (or `:config-reload`)
- **fzf**: Changes apply on next terminal session
- **bat / lsd**: Changes apply immediately
- **alacritty**: Restart Alacritty terminal (live reload is disabled for speed)
