# 🦸‍♂️ super-dotfiles

[![macOS](https://img.shields.io/badge/platform-macOS-16161e?style=flat-square&logo=apple&logoColor=c0caf5)](https://www.apple.com/macos/)
[![Rust-Powered](https://img.shields.io/badge/stack-Rust--first-ff9e64?style=flat-square&logo=rust&logoColor=16161e)](https://www.rust-lang.org/)
[![Neovim](https://img.shields.io/badge/editor-Neovim-7aa2f7?style=flat-square&logo=neovim&logoColor=c0caf5)](https://neovim.io/)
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
| **Editor** | Heavy IDE / bloated plugin soup | **[Neovim (`nvim`)](https://neovim.io/) + [`nvim-custom`](https://github.com/leouofa/nvim-custom)** | Neovim with a lean, customized config (`nvim-custom`) to speed things up while keeping full Vim ergonomics. |
| **Team Chat** | Slack Desktop *(Electron)* | **[`slk`](https://github.com/slk-cli/slk)** *(Rust)* | Native terminal Slack client. Keep your team comms inside `tmux` and kill massive Electron memory & CPU bloat. |
| **Shell & Prompt** | Oh-My-Zsh / Antigen / Sheldon | **[Fish](https://fishshell.com/) (zero plugins) + [`prmt`](https://github.com/3v0k4/prmt) + [`mise`](https://mise.jdx.dev/)** | Built-in autosuggestions, syntax highlighting, completions, and vi-mode out of the box—no plugin manager needed, ultra-lightweight Rust prompt, and unified polyglot version management. |
| **CLI Core** | `cat`, `ls` | **[`bat`](https://github.com/sharkdp/bat), [`lsd`](https://github.com/lsd-rs/lsd)** *(Rust)* | Syntax-highlighted previews and icon-rich listings. |
| **Desktop Context** | Floating macOS windows & `Cmd+Tab` | **Ctrl + ` + [tmux](https://github.com/tmux/tmux)** | Modal computer use: one keystroke summons your entire fullscreen workspace. |
| **App Switcher** | `Cmd+Tab` / Spotlight | **`octo-switch`** | Instant, Tokyo Night-themed app switching with pinned slots (`Safari`, `Antigravity`, `Mail`). |
| **Quick Scripts** | Hunting for scripts in terminals | **`octox`** | Global `Ctrl+'` hotkey launcher for Fish scripts with pinned actions (`add-todo`, `add-note`). |
| **Prompt & Runbook Engine** | Heavy prompt SDKs & cloud registries | **[`octo-com`](https://github.com/octopus-harness/octo-com)** *(Rust)* | Zero-bloat Markdown runbook & reusable prompt engine (`com` CLI + `octo-com` TUI) with sub-ms startup. |
| **Workspace Isolation** | Cluttered branches & browser dashboards | **[`octo-work`](https://github.com/octopus-harness/octo-work)** *(Rust)* | Keyboard-driven 3-pane Ratatui TUI workspace manager for AI agent harnesses and rapid developer task isolation. |
| **Runbooks** | Manual multi-step terminal routines | **`octo-run`** | Structured, repeatable runbooks (`~/.runs`) for consistent execution. |
| **Session Orchestration** | Manually recreating `tmux` layouts | **[`tmuxinator`](https://github.com/tmuxinator/tmuxinator)** | Declarative YAML `tmux` workspaces (`octopus`, `agi`)—launch full multi-window/pane setups in one command. |

---

## Max DX: Modal Computer Use

Traditional macOS window management forces you to hunt through overlapping windows, Spaces, and `Cmd+Tab` lists. `super-dotfiles` treats your terminal as a **modal operating environment**:

1. **Press Ctrl + `** from anywhere on macOS (powered by [Hammerspoon](https://www.hammerspoon.org/)).
2. **Alacritty** snaps into a borderless, `SimpleFullscreen` workspace—or hides just as fast when you need macOS.
3. **`tmux`** (`prefix Ctrl+A`, `escape-time 0`) becomes your real window manager: each project, repo, or context lives in its own clean session and windows.
4. **Neovim, `slk`, and `fish` + `fzf`** all run inside the same zero-latency modal plane—coding, navigating files, and answering Slack without ever touching the mouse or leaving the keyboard.

```mermaid
flowchart LR
    K["Caps Lock (Ctrl) + `"] -->|Hammerspoon Toggle| A["Alacritty (Buttonless Fullscreen)"]
    A --> T["tmux (Prefix: Ctrl+A · escape-time 0)"]
    T --> H["Neovim (nvim) — Code"]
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
| Ctrl + ` | Toggle / hide **Alacritty** |
| Ctrl + 0 | Focus **Google Chrome** |
| Ctrl + - | Focus **Antigravity** |
| Ctrl + 5 | Focus **Gemini** |

---

## Neovim (`nvim-custom`)

After running Helix (`hx`) for a while, we're switching back to **Neovim (`nvim`)**—this time powered by a lean, customized configuration at [**`leouofa/nvim-custom`**](https://github.com/leouofa/nvim-custom) to speed things up.

You get full Vim muscle-memory ergonomics, fast startup, and tailored workflows without the overhead of bloated plugin distributions.

---

## TUI Suite

For daily engineering, [`super-dotfiles`](.config/tmuxinator/octopus.yml) pairs `tmuxinator` (`mux octopus` / `tmuxinator start octopus`) with a dedicated suite of keyboard-driven [`octopus-harness`](https://github.com/orgs/octopus-harness/repositories?type=all) TUIs backed by local-first servers and Web UIs—keeping tasks, notes, persistent AI memory, and prompt engineering inside one zero-latency modal workspace:

| TUI | Server / Web UI | `octopus.yml` Window | Productivity Role |
| :--- | :--- | :--- | :--- |
| **[`doer-tui`](https://github.com/octopus-harness/doer-tui)** | **[`doer`](https://github.com/octopus-harness/doer)** | `prod` | Distraction-free todoing and checklist workbench. |
| **[`noteking-tui`](https://github.com/octopus-harness/noteking-tui)** | **[`noteking`](https://github.com/octopus-harness/noteking)** | `prod` | Markdown note-taking studio and project scratchpad workbench. |
| **[`memorable-tui`](https://github.com/octopus-harness/memorable-tui)** | **[`memorable`](https://github.com/octopus-harness/memorable)** | `dev` | Local-first persistent AI context and memory management studio. |
| **[`devbook-tui`](https://github.com/octopus-harness/devbook-tui)** | **[`devbook`](https://github.com/octopus-harness/devbook)** | `dev` | Prompt engineering workbench for organizing, previewing, and testing prompt templates. |

Alongside the `prod` and `dev` TUI pairs, [`.config/tmuxinator/octopus.yml`](.config/tmuxinator/octopus.yml) orchestrates the rest of the workspace:
- **`s`** *(startup)*: [`slk`](https://github.com/slk-cli/slk) for native terminal Slack.
- **`com`**: [`octo-com`](https://github.com/octopus-harness/octo-com) (`com`) and [`octo-work`](https://github.com/octopus-harness/octo-work) (`work`) for reusable runbooks and workspace isolation.
- **`ai`**: `opencode` for interactive AI coding sessions.
- **`octopus`**: [`octopus`](https://github.com/octopus-harness/octopus) (`octo`) harness.
- **`cli`**: `la` (`lsd -al`) shell window.

---

## Everything in Tokyo Night

A workspace you live in all day should look sharp. Every layer of the stack is unified under **Tokyo Night** so your eyes never fight mismatched palettes:

- **Alacritty**: [`.config/alacritty/tokyo-night.toml`](.config/alacritty/tokyo-night.toml)
- **Neovim**: Tokyo Night via [`leouofa/nvim-custom`](https://github.com/leouofa/nvim-custom)
- **tmux**: Custom Tokyo Night status bar, active pane borders, and copy-mode highlights (`#16161e`, `#7aa2f7`, `#9ece6a`, `#3b4261`) in [`.tmux.conf`](.tmux.conf)
- **fzf**: Matching Tokyo Night hex palette in [`.config/fish/config.fish`](.config/fish/config.fish)
- **slk**: `theme = "Tokyo Night True"` via [`.config/slk/themes/tokyo-night-true.toml`](.config/slk/themes/tokyo-night-true.toml)
- **mac appearance settings**:

<img src="docs/mac-appearance-settings.jpg" width="400" alt="macOS Appearance Settings" />

- **Text highlight Color:** #5B778E
- **Icon, widget & folder color:** #7F869B
- **Wallpaper**: [`wallpapers/gundam-space.jpg`](wallpapers/gundam-space.jpg)

<img src="wallpapers/gundam-space.jpg" width="400" alt="Gundam Space Wallpaper" />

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
- [Neovim (`nvim`)](https://neovim.io/) — Modal text editor (configured via [`leouofa/nvim-custom`](https://github.com/leouofa/nvim-custom))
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
- `ae` — Edit `~/.config/fish/config.fish` with Neovim (`nvim`)
- `ar` — Reload `~/.config/fish/config.fish`
- `cat` — Use `bat --paging=never` instead of `cat`
- `la` — List all files with `lsd -al`
- `cls` — Clear screen
- `find_large_files` — Find and sort large files
- `vi`, `vim`, `nv` — All open Neovim (`nvim`)
- `gco` — `git checkout`
- `gcam` — `git commit -am`
- `gpu` — `git push`
- `gs` — `git status`
- `tk` — Edit `~/.tmux.conf` with Neovim (`nvim`)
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

### Neovim Configuration
Neovim (`nvim`) is managed externally via [**`leouofa/nvim-custom`**](https://github.com/leouofa/nvim-custom) for a fast, customized setup.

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
- [`.config/sheldon/plugins.toml`](.config/sheldon/plugins.toml) — Sheldon Zsh plugin configuration
- [`.config/slk/config.toml`](.config/slk/config.toml) — Slk configuration
- [`.config/slk/themes/tokyo-night-true.toml`](.config/slk/themes/tokyo-night-true.toml) — Slk Tokyo Night True theme
- [`.hammerspoon/init.lua`](.hammerspoon/init.lua) — Hammerspoon configuration for mnemonic app shortcuts and `Ctrl + `` Alacritty toggle
- [`.config/bat/config`](.config/bat/config) — Bat configuration
- [`.config/lsd/config.yaml`](.config/lsd/config.yaml) — LSD configuration
- [`.config/tmuxinator/octopus.yml`](.config/tmuxinator/octopus.yml) — Tmuxinator workspace layout for the TUI Suite (`slk`, `prod`, `dev`, `com`, `ai`, `octopus`, `cli`)

---

## Applying Changes

After installation or updates:
- **fish**: Run `source ~/.config/fish/config.fish` (or `ar`) or restart your terminal
- **tmux**: Run `tmux source-file ~/.tmux.conf` or restart tmux
- **neovim**: Changes apply on next `nvim` launch (managed via [`leouofa/nvim-custom`](https://github.com/leouofa/nvim-custom))
- **fzf**: Changes apply on next terminal session
- **bat / lsd**: Changes apply immediately
- **alacritty**: Restart Alacritty terminal (live reload is disabled for speed)
