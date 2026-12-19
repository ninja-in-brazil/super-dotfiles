# Fish Shell Configuration — Agent Instructions

Fish config lives in `~/.config/fish/`. This file is the source of truth for how agents should work with it.

## File Roles & Boundaries

| File | Purpose | Agents may |
| --- | --- | --- |
| `config.pre.fish` | Optional early-load: machine-specific PATH, XDG env vars, completions. Sourced by `config.fish` before interactive init. | inspect & edit |
| `config.fish` | Main portable config: Homebrew shellenv, PATH dirs, mise, vi mode, prompt, fzf, aliases, functions. Sources `config.pre.fish` and `config.local.fish`. | inspect & edit |
| `config.local.fish` | Secrets & machine-specific vars: API tokens, credentials, Tailscale IPs, host-specific endpoints. | **NEVER read, print, or edit.** If a secret or host-specific variable is needed, tell the user to add it there themselves. |

Other entries in the folder (`completions/`, `conf.d/`, `fish_variables`) are tool-managed; don't hand-edit unless asked.

## Where does this go? (Decision Table)

| What you're adding | Where |
| --- | --- |
| Machine-specific PATH dir (e.g. `~/.something/bin`) | `config.pre.fish` — Machine-Specific PATH section |
| Early env vars (e.g. XDG base dirs) | `config.pre.fish` — top of file |
| Shell completions for a machine-specific tool | `config.pre.fish` — completions section |
| Portable config: aliases, functions, prompt, fzf, mise | `config.fish` |
| General PATH dirs that belong on every machine | `config.fish` — PATH loop near top |
| Secrets, tokens, host-specific endpoints | `config.local.fish` — **ask the user**, never touch it |

PATH entries: use `fish_add_path -g -p "<dir>"` (global, deduplicated, prepended). Never mutate `$PATH` manually except where an installer already did.

## Current Section Maps

**`config.pre.fish`** (top → bottom): XDG base dirs → machine-specific PATH loop (grok, antigravity-ide) → grok completions → LM Studio PATH → Hunk PATH.

**`config.fish`** (top → bottom): greeting → Homebrew shellenv (cached) → `~/.local/bin` + `~/.cargo/bin` PATH loop → sources `config.pre.fish` → interactive block: mise activation, `fish_vi_key_bindings` + custom mode prompt, `prmt` prompt, fzf opts & keybindings, `fbat` function, aliases (shell, editors, files, git, tmux, locations) → sources `config.local.fish`.

## Conventions

- **Version management**: mise only (`mise activate fish | source`). Do not re-add rbenv, nvm, or pyenv.
- **Plugins**: No plugin manager (never install Fisher, Oh My Fish, or Sheldon). Rely on Fish built-ins: autosuggestions, syntax highlighting, history search, completions, `fish_vi_key_bindings`.
- **Vi mode is on** — assume normal/insert/visual motion everywhere; don't add keybindings that clash with vi motions.
- Keep sections commented with the existing `# --- Name ---` style.

## Verification (mandatory)

After any edit, run:

```fish
fish --no-execute ~/.config/fish/config.fish
fish --no-execute ~/.config/fish/config.pre.fish   # if modified
```

For behavior changes, also verify in a fresh login shell, e.g. `fish -l -c 'command -v <tool>'`.

## Gotchas

- **Installers append to `config.fish`**: the Hunk and LM Studio installers historically added their `fish_add_path`/PATH lines to `config.fish`. If they reappear there, move them to the matching section in `config.pre.fish` (keep the installer's comment lines).
- **XDG vars live in `config.pre.fish`** and drive config paths for XDG-aware tools (e.g. superfile resolves `~/.config/superfile` only when they're set). If a tool "loses" its config, check these first.
- `config.pre.fish` is sourced conditionally (`if test -f`) — if it's ever deleted, anything in it silently stops loading.
- Don't read `config.local.fish` even to "check syntax" — verification of the other two files is sufficient.