# Shell Configuration (`~/.config/fish/config.fish`) — Agent Instructions

## File Roles & Boundaries

- **`~/.config/fish/config.pre.fish`** (optional pre-init): Sourced before main `~/.config/fish/config.fish` interactive initialization (e.g., early `PATH` overrides via `fish_add_path -p`, or `fish_complete_path` additions). Agents may inspect and edit `~/.config/fish/config.pre.fish` if early-load setup is required.
- **`~/.config/fish/config.fish`** (main config): Portable Fish configuration (Homebrew `shellenv`, `fish_add_path -p`, `mise`, `prmt`, `fzf`, `fish_vi_key_bindings`, aliases, and functions). Agents may inspect and edit `~/.config/fish/config.fish`.
- **`~/.config/fish/config.local.fish`** (secrets & machine-specific): Holds API tokens, credentials, Tailscale IPs, and host-specific endpoints. **Agents must NEVER read, print, or edit `~/.config/fish/config.local.fish`.** If a secret or machine-specific variable is needed, instruct the user to add it to `~/.config/fish/config.local.fish` themselves.

## Conventions

- **PATH**: Add new directories using `fish_add_path -p` in `~/.config/fish/config.fish` (or `~/.config/fish/config.pre.fish` for early-load).
- **Version management**: Use `mise` (`mise activate fish | source`). Do not re-add `rbenv`, `nvm`, or `pyenv`.
- **Plugins**: No plugin manager is used (do not install Fisher, Oh My Fish, or Sheldon). Rely on Fish built-ins (autosuggestions, syntax highlighting, history search, completions, `fish_vi_key_bindings`).

## Verification

- Always run `fish --no-execute ~/.config/fish/config.fish` (and `fish --no-execute ~/.config/fish/config.pre.fish` if modified) after making any edits.
