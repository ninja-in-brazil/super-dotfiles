# 🦸‍♂️ super-dotfiles

[![macOS](https://img.shields.io/badge/platform-macOS-16161e?style=flat-square&logo=apple&logoColor=c0caf5)](https://www.apple.com/macos/)
[![Rust-Powered](https://img.shields.io/badge/stack-Rust--first-ff9e64?style=flat-square&logo=rust&logoColor=16161e)](https://www.rust-lang.org/)
[![Neovim](https://img.shields.io/badge/editor-Neovim-7aa2f7?style=flat-square&logo=neovim&logoColor=c0caf5)](https://neovim.io/)
[![tmux](https://img.shields.io/badge/multiplexer-tmux-9ece6a?style=flat-square)](https://github.com/tmux/tmux)
[![Tokyo Night](https://img.shields.io/badge/theme-Tokyo%20Night-bb9af7?style=flat-square)](https://github.com/enkia/tokyo-night-vscode-theme)

**Make your Mac feel like a tuned instrument.**

`super-dotfiles` is an opinionated, Rust-first, modal macOS environment engineered for maximum responsiveness and zero bloat—stripping away sluggish Electron apps, brittle plugin managers, and window-juggling friction.

---

## Quick Start

### 1. Remap Caps Lock → Control (macOS)
This entire setup is built around having **Control** on the home row:

1. Open **System Settings** → **Keyboard** → **Keyboard Shortcuts...**
2. Click **Modifier Keys...** (bottom right)
3. Select your keyboard and change **Caps Lock** to **Control**
4. Click **OK**

This single change makes ``Ctrl + ` ``, `Ctrl + A` (tmux prefix), and `Ctrl + H/J/K/L` effortless.

### 2. Install Dependencies
Install the core stack via [Homebrew](https://brew.sh/) and Cargo:

- **Terminal & Multiplexer**: [Alacritty](https://alacritty.org/), [tmux](https://github.com/tmux/tmux), [tmuxinator](https://github.com/tmuxinator/tmuxinator)
- **Shell & Prompt**: [Fish](https://fishshell.com/) (zero plugins), [prmt](https://github.com/3v0k4/prmt), [mise](https://mise.jdx.dev/)
- **Editor & CLI**: [Neovim (`nvim`)](https://neovim.io/) (via [`leouofa/nvim-custom`](https://github.com/leouofa/nvim-custom)), [fzf](https://github.com/junegunn/fzf), [bat](https://github.com/sharkdp/bat), [lsd](https://github.com/lsd-rs/lsd), `hunk`, `superfile` (`spf`)
- **macOS & Comms**: [Hammerspoon](https://www.hammerspoon.org/), [slk](https://github.com/slk-cli/slk), [tidemail](https://github.com/allisonhere/tidemail)

### 3. Install `super-dotfiles`
Back up your existing configs to `~/.backups` (with timestamps) and install the repository files:

```bash
./scripts/install.sh
```

### 4. Enable Mnemonic App Shortcuts (Hammerspoon)
Install [Hammerspoon](https://www.hammerspoon.org/) and reload its config. `./scripts/install.sh` installs [`.hammerspoon/init.lua`](.hammerspoon/init.lua) with the ``Ctrl + ` `` Alacritty toggle and `launchOrFocus` bindings:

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

### 5. Updating & Downsync
Pull updates from this repo into `$HOME` (with automatic timestamped backups):

```bash
./scripts/install.sh
```

Copy live configuration changes from `$HOME` back into this repository (skipping `~/.config/fish/config.local.fish` secrets):

```bash
# Preview changes
./scripts/downsync.sh --dry-run

# Sync files into the repo
./scripts/downsync.sh
```

Edit the `FILES` array in [`scripts/downsync.sh`](scripts/downsync.sh) to add or remove tracked paths (relative to `$HOME`).

---

## How It Flows: Modal DX & App Shortcuts

Traditional macOS window management forces you to hunt through overlapping windows, Spaces, and `Cmd+Tab` lists. `super-dotfiles` treats your terminal as a **modal operating environment** and binds core macOS apps to deterministic `Ctrl + <key>` chords:

1. **Press ``Ctrl + ` ``** from anywhere on macOS (powered by [Hammerspoon](https://www.hammerspoon.org/)).
2. **Alacritty** snaps into a borderless, `SimpleFullscreen` workspace—or hides just as fast when you need macOS.
3. **`tmux`** (`prefix Ctrl+A`, `escape-time 0`) acts as your window manager, isolating each project or context into its own session and windows.
4. **Neovim, `slk`, and `fish` + `fzf`** run inside the same zero-latency modal plane—coding, navigating files, and answering Slack without leaving the keyboard.

```mermaid
flowchart LR
    K["Caps Lock (Ctrl) + `"] -->|Hammerspoon Toggle| A["Alacritty (Buttonless Fullscreen)"]
    A --> T["tmux (Prefix: Ctrl+A · escape-time 0)"]
    T --> H["Neovim (nvim) — Code"]
    T --> S["slk — Team Chat"]
    T --> Z["fish + fzf + prmt — Shell"]
```

For GUI apps outside the terminal, [`.hammerspoon/init.lua`](.hammerspoon/init.lua) eliminates Spaces by binding apps to muscle-memory chords:

| Chord | Action |
| :--- | :--- |
| ``Ctrl + ` `` | Toggle / hide **Alacritty** |
| `Ctrl + -` | Focus **Antigravity** |
| `Ctrl + 5` | Focus **Gemini** |
| `Ctrl + 8` | Focus **Safari** |

---

## The Stack & TUI Suite

### Core Stack
Most dev setups accumulate slow abstractions: Electron apps eating gigabytes of RAM, shell frameworks taking seconds to initialize, and editor configs held together by fragile plugin managers. This stack optimizes for **minimum bloat, maximum Rust, and zero-lag modal control**:

| Layer | Traditional Bloat | Tuned Instrument (`super-dotfiles`) | Why It Wins |
| :--- | :--- | :--- | :--- |
| **Terminal** | Heavy, sluggish terminals | **[Alacritty](https://alacritty.org/)** *(Rust)* | GPU-accelerated, `Buttonless`, `SimpleFullscreen`, `history = 0` (scrollback delegated to `tmux`). |
| **Editor** | Heavy IDE / bloated plugin soup | **[Neovim (`nvim`)](https://neovim.io/) + [`nvim-custom`](https://github.com/leouofa/nvim-custom)** | Lean custom config for fast startup and full Vim ergonomics without plugin-distro overhead. |
| **Team Chat** | Slack Desktop *(Electron)* | **[`slk`](https://github.com/slk-cli/slk)** *(Rust)* | Native terminal Slack client inside `tmux`—kills Electron memory and CPU bloat. |
| **Email** | Heavy Mail / Webmail tabs | **[`tidemail`](https://github.com/allisonhere/tidemail)** | Terminal email client inside `tmux`—keeps inbox triage keyboard-driven and bloat-free. |
| **Shell & Prompt** | Oh-My-Zsh / Antigen / Sheldon | **[Fish](https://fishshell.com/) (zero plugins) + [`prmt`](https://github.com/3v0k4/prmt) + [`mise`](https://mise.jdx.dev/)** | Built-in autosuggestions, syntax highlighting, completions, and vi-mode; sub-ms Rust prompt; polyglot version manager. |
| **CLI Core** | `cat`, `ls` | **[`bat`](https://github.com/sharkdp/bat), [`lsd`](https://github.com/lsd-rs/lsd)** *(Rust)* | Syntax-highlighted previews and icon-rich directory listings. |
| **Git Diff** | Raw `git diff` | **`hunk`** (`hd`) | Clean, Tokyo Night-themed terminal diff viewer. |
| **File Manager** | Finder / GUI file browsers | **`superfile`** (`sf`) | Keyboard-driven terminal file manager with previews and themes. |
| **Desktop Context** | Floating macOS windows & `Cmd+Tab` | **``Ctrl + ` `` + [tmux](https://github.com/tmux/tmux)** | Modal computer use: one keystroke summons your entire fullscreen workspace. |
| **App Switcher** | `Cmd+Tab` / Spotlight | **`octo-switch`** | Instant, Tokyo Night-themed app switcher with pinned slots (`Safari`, `Antigravity`, `Mail`). |
| **Quick Scripts** | Hunting for scripts in terminals | **`octox`** | Global `Ctrl+'` hotkey launcher for Fish scripts with pinned actions (`add-todo`, `add-note`). |
| **Prompt & Runbook Engine** | Heavy prompt SDKs & cloud registries | **[`octo-com`](https://github.com/octopus-harness/octo-com)** *(Rust)* | Zero-bloat Markdown runbook & reusable prompt engine (`com` CLI + `octo-com` TUI) with sub-ms startup. |
| **Workspace Isolation** | Cluttered branches & browser dashboards | **[`octo-work`](https://github.com/octopus-harness/octo-work)** *(Rust)* | Keyboard-driven 3-pane Ratatui TUI workspace manager for AI agent harnesses and task isolation. |
| **Runbooks** | Manual multi-step terminal routines | **`octo-run`** | Structured, repeatable runbooks (`~/.runs`) for consistent execution. |
| **MCP Management** | Bloated, always-on MCP server configs | **[`mcp-tower`](https://github.com/octopus-harness/mcp-tower)** (`mcp`) | Quickly toggle MCP servers on and off to keep the LLM context lean. |
| **Session Orchestration** | Manually recreating `tmux` layouts | **[`tmuxinator`](https://github.com/tmuxinator/tmuxinator)** | Declarative YAML `tmux` workspaces (`octopus`, `agi`)—launch full multi-window setups in one command. |

### TUI Suite (`tmuxinator`)
For daily engineering, [`.config/tmuxinator/octopus.yml`](.config/tmuxinator/octopus.yml) (`mux octopus` / `tmuxinator start octopus`) pairs `tmuxinator` with a suite of keyboard-driven [`octopus-harness`](https://github.com/orgs/octopus-harness/repositories?type=all) TUIs backed by local-first servers and Web UIs:

| TUI | Server / Web UI | `octopus.yml` Window | Productivity Role |
| :--- | :--- | :--- | :--- |
| **[`doer-tui`](https://github.com/octopus-harness/doer-tui)** | **[`doer`](https://github.com/octopus-harness/doer)** | `prd` | Distraction-free todoing and checklist workbench. |
| **[`noteking-tui`](https://github.com/octopus-harness/noteking-tui)** | **[`noteking`](https://github.com/octopus-harness/noteking)** | `prd` | Markdown note-taking studio and project scratchpad workbench. |
| **[`memorable-tui`](https://github.com/octopus-harness/memorable-tui)** | **[`memorable`](https://github.com/octopus-harness/memorable)** | `dev` | Local-first persistent AI context and memory management studio. |
| **[`devbook-tui`](https://github.com/octopus-harness/devbook-tui)** | **[`devbook`](https://github.com/octopus-harness/devbook)** | `dev` | Prompt engineering workbench for organizing, previewing, and testing prompt templates. |
| **[`macronx-tui`](https://github.com/macron1-automations/macronx-tui)** | **[`macronx`](https://github.com/macron1-automations/macronx)** | `i` | AI workflow automation. |

Remaining windows in [`.config/tmuxinator/octopus.yml`](.config/tmuxinator/octopus.yml):
- **`d`** *(startup)*: `wtf` dashboard.
- **`s`**: [`slk`](https://github.com/slk-cli/slk) for native terminal Slack.
- **`i`**: [`macronx-tui`](https://github.com/macron1-automations/macronx-tui) for AI workflow automation and [`tidemail`](https://github.com/allisonhere/tidemail) for terminal email.
- **`ai`**: `opencode` for interactive AI coding sessions.
- **`cli`**: `la` (`lsd -al`) shell window.

Still hooked up, just not started by default in [`.config/tmuxinator/octopus.yml`](.config/tmuxinator/octopus.yml):
- **`com`**: [`octo-com`](https://github.com/octopus-harness/octo-com) (`com`) and [`octo-work`](https://github.com/octopus-harness/octo-work) (`work`) for reusable runbooks and workspace isolation.
- **`octo`**: [`octopus`](https://github.com/octopus-harness/octopus) (`octo`) harness.

---

## Everything in Tokyo Night

Every layer of the stack shares a unified **Tokyo Night** palette:

- **Alacritty**: [`.config/alacritty/tokyo-night.toml`](.config/alacritty/tokyo-night.toml)
- **Neovim**: Tokyo Night via [`leouofa/nvim-custom`](https://github.com/leouofa/nvim-custom)
- **tmux**: Custom status bar, active pane borders, and copy-mode highlights (`#16161e`, `#7aa2f7`, `#9ece6a`, `#3b4261`) in [`.tmux.conf`](.tmux.conf)
- **fzf**: Matching Tokyo Night hex palette in [`.config/fish/config.fish`](.config/fish/config.fish)
- **slk**: `theme = "Tokyo Night True"` via [`.config/slk/themes/tokyo-night-true.toml`](.config/slk/themes/tokyo-night-true.toml)
- **hunk**: `theme = "tokyo-night"` in [`.config/hunk/config.toml`](.config/hunk/config.toml)
- **superfile**: `tokyonight` theme in [`.config/superfile/theme/tokyonight.toml`](.config/superfile/theme/tokyonight.toml)
- **octo-switch**: Matching palette in [`.config/octo-switch/config.toml`](.config/octo-switch/config.toml)
- **macOS Appearance**: Text highlight `#5B778E`, Icon/widget/folder `#7F869B`

<img src="docs/mac-appearance-settings.jpg" width="400" alt="macOS Appearance Settings" />

- **Wallpaper**: [`wallpapers/gundam-space.jpg`](wallpapers/gundam-space.jpg)

<img src="wallpapers/gundam-space.jpg" width="400" alt="Gundam Space Wallpaper" />

---

## Reference

### Shortcuts & Key Combinations

#### Fish Aliases
| Category | Alias | Command |
| :--- | :--- | :--- |
| **Shell & Config** | `short` | `cat ~/.config/fish/config.fish` |
| | `ae` | `nvim ~/.config/fish/config.fish` |
| | `ael` | `nvim ~/.config/fish/config.local.fish` |
| | `ar` | `source ~/.config/fish/config.fish` |
| | `rshell` | `exec fish -l` |
| | `cls` | `clear` |
| **Editors** | `vi`, `vim`, `nv` | `nvim` |
| **Files & Tools** | `cat` | `bat --paging=never` |
| | `la` | `lsd -al` |
| | `find_large_files` | `du -sh * \| sort -hr \| head -n 100` |
| | `hd` | `hunk diff` |
| | `sf` | `spf` |
| | `mcp` | `mcp-tower` |
| | `tailscale` | `/Applications/Tailscale.app/Contents/MacOS/Tailscale` |
| **Git** | `gs` | `git status` |
| | `gco` | `git checkout` |
| | `gcam` | `git commit -am` |
| | `gpu` | `git push` |
| **Tmux** | `tk` | `nv ~/.tmux.conf` |
| | `ta` | `tmux a` |
| | `tko` | `tmux kill-server` |
| | `mux` | `tmuxinator` |
| **Locations** | `co` | `cd ~/src/octopus/` |
| | `cs` | `cd ~/src/` |

#### Fish & FZF Key Bindings
- `Ctrl+R` — FZF history search (insert and command mode, `--tmux --layout reverse --border top`)
- `Ctrl+T` — FZF file finder with `bat` preview (`~3` lines above cursor)
- `Ctrl+C` — Cancel FZF
- `fbat` — FZF file selection with `bat --paging=never` preview

#### Tmux Key Bindings
| Binding | Action |
| :--- | :--- |
| `Ctrl+A` | Prefix key (remapped from `Ctrl+B`) |
| `Ctrl+A` → `a` | Send prefix to inner application |
| `Ctrl+A` → `Ctrl+A` | Switch to last window |
| `v` or `Ctrl+V` | Split vertically (50% width, current path) |
| `s` or `Ctrl+S` | Split horizontally (50% height, current path) |
| `Ctrl+H/J/K/L` | Smart pane navigation (Vim/Neovim-aware) |
| `H`, `J`, `K`, `L` | Resize panes (5 units) |
| `c` | Create new window in current path |
| `e` / `E` | Enable / disable pane synchronization |
| `r` | Reload `~/.tmux.conf` |
| `Ctrl+D` | Detach client |

#### superfile Key Bindings (Vim Preset)
[`.config/superfile/hotkeys.toml`](.config/superfile/hotkeys.toml) uses superfile's official [vim-like preset](https://superfile.dev/configure/custom-hotkeys/).

**Navigation**
| Action | Key |
| :--- | :--- |
| Down / Up | `j` / `k` |
| Parent directory | `-` |
| Confirm / open | `enter` |
| Page up / down | `pgup` / `pgdown` |
| Search | `/` |

**File Operations**
| Action | Key |
| :--- | :--- |
| Copy | `y` |
| Cut | `x` |
| Paste | `p` |
| Delete (recycle) | `d` |
| Permanently delete | `D` |
| Copy path | `Y` |
| Copy cwd | `c` |

**Panels & Focus**
| Action | Key |
| :--- | :--- |
| Next / previous panel | `tab` / `shift+tab` |
| New / close panel | `n` / `q` |
| Split panel | `N` |
| Toggle preview | `f` |
| Focus sidebar | `ctrl+s` |
| Focus metadata | `ctrl+d` |
| Focus process bar | `ctrl+p` |
| Toggle footer | `ctrl+f` |

**Modes & Misc**
| Action | Key |
| :--- | :--- |
| Select mode | `m` (then `J` / `K` extend, `A` select all) |
| Create file / dir | `a` |
| Rename | `r` |
| Open with editor | `e` (file) / `E` (directory) |
| Command line | `:` |
| spf prompt | `>` |
| Help | `?` |
| Toggle dotfiles | `.` |
| Pin directory | `P` |
| Extract / compress | `ctrl+e` / `ctrl+a` |
| Sort menu / reverse | `o` / `R` |
| Zoxide | `z` |
| **Quit** | `ctrl+c` (`esc` only cancels typing) |
| Quit + cd shell | `Q` |

### Configuration Files

#### Home & Root Directories
- [`.tmux.conf`](.tmux.conf) — Tmux configuration with custom keybindings and Tokyo Night status bar
- [`.fzf.zsh`](.fzf.zsh) — Legacy FZF Zsh integration
- [`.hammerspoon/init.lua`](.hammerspoon/init.lua) — Hammerspoon mnemonic app shortcuts and ``Ctrl + ` `` Alacritty toggle
- [`AGENTS.md`](AGENTS.md) — Agent instructions for Fish shell boundaries (`~/.config/fish/config.local.fish` is reserved for secrets and machine-specific overrides)

#### `.config` Directory
- [`.config/fish/config.fish`](.config/fish/config.fish) — Portable Fish config (`mise`, `prmt`, `fzf`, `fish_vi_key_bindings`, aliases, and functions)
- [`.config/alacritty/alacritty.toml`](.config/alacritty/alacritty.toml) — Alacritty terminal configuration (`SimpleFullscreen`, `Buttonless`)
- [`.config/alacritty/tokyo-night.toml`](.config/alacritty/tokyo-night.toml) — Alacritty Tokyo Night theme
- [`.config/slk/config.toml`](.config/slk/config.toml) — Slk configuration
- [`.config/slk/themes/tokyo-night-true.toml`](.config/slk/themes/tokyo-night-true.toml) — Slk Tokyo Night True theme
- [`.config/bat/config`](.config/bat/config) — Bat configuration
- [`.config/lsd/config.yaml`](.config/lsd/config.yaml) & [`.config/lsd/colors.yaml`](.config/lsd/colors.yaml) — LSD configuration and color theme
- [`.config/hunk/config.toml`](.config/hunk/config.toml) — `hunk` diff viewer configuration
- [`.config/superfile/`](.config/superfile/) — `superfile` configuration (`config.toml`, `hotkeys.toml`, and `theme/` themes); requires setting the config location per the [superfile config path docs](https://superfile.dev/configure/config-file-path/)
- [`.config/octo-com/config.json`](.config/octo-com/config.json) & [`.config/octo-com/vars.yml`](.config/octo-com/vars.yml) — `octo-com` runbook engine config and variables
- [`.config/octo-run/config.json`](.config/octo-run/config.json) — `octo-run` configuration
- [`.config/octo-switch/config.toml`](.config/octo-switch/config.toml) — `octo-switch` pinned apps and Tokyo Night theme
- [`.config/octox/config.toml`](.config/octox/config.toml) — `octox` hotkey (`Ctrl+'`) and pinned Fish scripts
- [`.config/tmuxinator/octopus.yml`](.config/tmuxinator/octopus.yml) & [`.config/tmuxinator/agi.yml`](.config/tmuxinator/agi.yml) — Tmuxinator workspace layouts

### Applying Changes
- **fish**: Run `source ~/.config/fish/config.fish` (or `ar`) or restart your terminal
- **tmux**: Press `Ctrl+A` → `r` or run `tmux source-file ~/.tmux.conf`
- **neovim**: Changes apply on next `nvim` launch (managed via [`leouofa/nvim-custom`](https://github.com/leouofa/nvim-custom))
- **fzf / bat / lsd**: Changes apply on next terminal session (or immediately for `bat`/`lsd`)
- **alacritty**: Restart Alacritty (live reload is disabled for speed)
