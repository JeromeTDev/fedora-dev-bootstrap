set -g fish_greeting

# Standard-Editor
set -gx EDITOR nvim
set -gx VISUAL nvim

if status is-interactive

    # opencode
    fish_add_path $HOME/.opencode/bin

    # fzf Vi-Mode aktivieren
    set -x FZF_DEFAULT_OPTS "--bind 'h:up,j:down,k:up,l:accept' --reverse"
    set -x FZF_TMUX 0
    set -x FZF_DEFAULT_COMMAND 'find .'
end

function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if set cwd (command cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

# =====
# Aliases
# =====

alias v="nvim" # Neovim als Standard-Editor
alias lg="lazygit" # Git im Terminal
alias fast="fastfetch"
alias ld="lazydocker"
alias dcd="docker compose -f docker/compose.yml"

alias dev="cd ~/dev"
alias dot="cd ~/.dotfiles"
alias wiki="cd ~/MEGA/Studium/2.\ Gehirn/Dev\ Wiki"
alias c="clear"

mise activate fish | source
starship init fish | source
zoxide init fish | source

fish_add_path --prepend ~/.npm-global/bin
