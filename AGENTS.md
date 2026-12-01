# Shell Configuration (`~/.zshrc`) — Agent Instructions

## File Roles & Boundaries

- **`~/.zshrc.pre`** (optional pre-init): Sourced before main `~/.zshrc` initialization (e.g., early `HOMEBREW_PREFIX`, `PATH` overrides, or environment setup needed before `mise`/`sheldon`/`compinit`). Agents may inspect and edit `~/.zshrc.pre` if early-load setup is required.
- **`~/.zshrc`** (main config): Portable Zsh configuration (`typeset -U path fpath`, `compinit -C`, `mise`, `sheldon`, `starship`, `fzf`, aliases, and functions). Agents may inspect and edit `~/.zshrc`.
- **`~/.zshrc.local`** (secrets & machine-specific): Holds API tokens, credentials, Tailscale IPs, and host-specific endpoints. **Agents must NEVER read, print, or edit `~/.zshrc.local`.** If a secret or machine-specific variable is needed, instruct the user to add it to `~/.zshrc.local` themselves.
- **`~/.config/sheldon/plugins.toml`**: Declarative Zsh plugin list managed by Sheldon.

## Conventions

- **PATH**: Add new directories to the `path=(...)` array in `~/.zshrc` (deduplicated via `typeset -U path fpath`).
- **Version management**: Use `mise` (`mise activate zsh`). Do not re-add `rbenv`, `nvm`, or `pyenv`.
- **Plugins**: Add Zsh plugins to `~/.config/sheldon/plugins.toml` and run `sheldon lock --update`. Do not use `antigen` or `oh-my-zsh`.

## Verification

- Always run `zsh -n ~/.zshrc` (and `zsh -n ~/.zshrc.pre` if modified) after making any edits.
