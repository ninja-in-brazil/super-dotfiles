# --- Greeting ---
set -g fish_greeting

# --- Homebrew & Base PATH (cached & deduplicated) ---
if test -x /opt/homebrew/bin/brew
    __fish_source_cached brew /opt/homebrew/bin/brew /opt/homebrew/bin/brew shellenv
end

for dir in "$HOME/.local/bin" "$HOME/.cargo/bin"
    if test -d "$dir"
        fish_add_path -g -p "$dir"
    end
end

# --- Machine-Specific PATH & Completions (pre-init) ---
if test -f ~/.config/fish/config.pre.fish
    source ~/.config/fish/config.pre.fish
end

if status is-interactive
    # --- Version Manager (mise: replaces rbenv, nvm, pyenv) ---
    if type -q mise
        __fish_source_cached mise (command -s mise) mise activate fish
    end

    # --- Vi Mode (native Fish replacement for zsh-vi-mode) ---
    fish_vi_key_bindings

    function fish_mode_prompt
        switch $fish_bind_mode
            case default
                set_color 7aa2f7
                echo -n "[N] "
            case insert
                set_color 9ece6a
                echo -n "[I] "
            case replace_one replace
                set_color f7768e
                echo -n "[R] "
            case visual
                set_color bb9af7
                echo -n "[V] "
        end
        set_color normal
    end

    # --- Prompt ---
    if type -q prmt
        function fish_prompt
            set -l last_status $status
            prmt --shell none --code $last_status "{path:#7dcfff:s} {git:#bb9af7:s:on :} {ok:#9ece6a}{fail:#f7768e} "
        end
    end

    # --- FZF ---
    set -gx FZF_DEFAULT_OPTS "--tmux --layout reverse --border top --color=fg:#c0caf5,bg:#16161e,hl:#7aa2f7,fg+:#c0caf5,bg+:#283457,hl+:#7dcfff,info:#7aa2f7,prompt:#7dcfff,pointer:#7dcfff,marker:#9ece6a,spinner:#9ece6a,header:#ff9e64,border:#3b4261,gutter:#16161e"
    set -gx FZF_CTRL_T_OPTS "--tmux --layout reverse --border top --preview 'bat --color=always {}' --preview-window '~3'"

    if type -q fzf
        __fish_source_cached fzf (command -s fzf) fzf --fish
    end

    function fbat
        set -l file (fzf --preview='bat --style=numbers --color=always {}')
        if test -n "$file"
            bat "$file" --paging=never
        end
    end

    # --- Environment ---
    set -gx EDITOR nvim

    # --- Aliases: Shell & Config ---
    alias short="cat ~/.config/fish/config.fish"
    alias ae="nvim ~/.config/fish/config.fish"
    alias ael="nvim ~/.config/fish/config.local.fish"
    alias ar="source ~/.config/fish/config.fish"
    alias rshell="exec fish -l"
    alias cls="clear"

    # --- Aliases: Editors & Notes ---
    alias vi="nvim"
    alias vim="nvim"
    alias nv="nvim"

    # --- Aliases: Files & Tools ---
    alias cat="bat --paging=never"
    alias la="lsd -al"
    alias find_large_files="du -sh * | sort -hr | head -n 100"
    alias hd="hunk diff"
    alias sf="spf"
    alias mcp="mcp-tower"
    alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"

    # --- Aliases: Git ---
    alias gco="git checkout"
    alias gcam="git commit -am"
    alias gpu="git push"
    alias gs="git status"

    # --- Aliases: Tmux ---
    alias tk="nv ~/.tmux.conf"
    alias ta="tmux a"
    alias tko="tmux kill-server"
    alias mux="tmuxinator"

    # --- Aliases: Location ---
    alias co="cd ~/src/octopus/"
    alias cs="cd ~/src/"

end

# --- Local / Machine-Specific Overrides & Secrets ---
if test -f ~/.config/fish/config.local.fish
    source ~/.config/fish/config.local.fish
end
