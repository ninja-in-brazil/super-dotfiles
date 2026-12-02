# --- PATH Management (deduplicated) ---
typeset -U path fpath
for dir in "$HOME/.local/bin" "$HOME/.cargo/bin"; do
  [[ -d "$dir" ]] && path=("$dir" $path)
done
export PATH

# --- Machine-Specific PATH & Completions (pre-compinit) ---
[[ -f ~/.zshrc.pre ]] && source ~/.zshrc.pre

# --- Completions ---
autoload -Uz compinit && compinit -C

# --- Version Manager (mise: replaces rbenv, nvm, pyenv) ---
if command -v mise &>/dev/null; then
  eval "$(mise activate zsh)"
fi

# --- Plugins (Sheldon: replaces antigen & oh-my-zsh) ---
if command -v sheldon &>/dev/null; then
  eval "$(sheldon source)"
fi

# --- Prompt ---
if command -v prmt &>/dev/null; then
  setopt PROMPT_SUBST
  PROMPT='$(prmt --shell zsh --code $? "{path:cyan:s} {git:purple:s:on :} {ok:green}{fail:red} ")'
fi

# --- FZF ---
export FZF_CTRL_C_COMMAND="true"
export FZF_DEFAULT_OPTS="--tmux --layout reverse --border top --color=fg:#c0caf5,bg:#16161e,hl:#7aa2f7,fg+:#c0caf5,bg+:#283457,hl+:#7dcfff,info:#7aa2f7,prompt:#7dcfff,pointer:#7dcfff,marker:#9ece6a,spinner:#9ece6a,header:#ff9e64,border:#3b4261,gutter:#16161e"
export FZF_CTRL_T_OPTS="--tmux --layout reverse --border top --preview 'bat --color=always {}' --preview-window '~3'"

if command -v fzf &>/dev/null; then
  eval "$(fzf --zsh)"
fi

fbat() {
  local file
  file=$(fzf --preview='bat --style=numbers --color=always {}')
  [[ -n "$file" ]] && bat "$file" --paging=never
}

# --- Environment ---
export EDITOR="hx"
bindkey -v

# --- Aliases: Shell & Config ---
alias short="cat ~/.zshrc"
alias ae="hx ~/.zshrc"
alias ar="source ~/.zshrc"
alias rshell="exec $SHELL -l"
alias cls="clear"

# --- Aliases: Editors & Notes ---
alias vi="hx"
alias vim="hx"
alias nv="hx"

# --- Aliases: Files & Tools ---
alias cat="bat --paging=never"
alias la="lsd -al"
alias find_large_files="du -sh * | sort -hr | head -n 100"
alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"

# --- Aliases: Git ---
alias gco="git checkout"
alias gcam="git commit -am"
alias gpu="git push"
alias gs="git status"

# --- Aliases: Tmux ---
alias tk="hx ~/.tmux.conf"
alias ta="tmux a"
alias tko="tmux kill-server"
alias mux="tmuxinator"

# --- Local / Machine-Specific Overrides & Secrets ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
