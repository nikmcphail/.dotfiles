function fish_greeting
    fastfetch
end

set -x MANROFFOPT -c
set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"

set -gx EDITOR nvim

fish_add_path ~/.local/bin ~/.cargo/bin

# Alias cd to zoxide
alias cd='z'
alias ..='cd ..'

# Alias ls to eza
alias ls='eza -al --color=always --group-directories-first --icons=always'
alias la='eza -a --color=always --group-directories-first --icons=always'
alias ll='eza -l --color=always --group-directories-first --icons=always'
alias lt='eza -aT --color=always --group-directories-first --icons=always'
alias l.="eza -a | rg -e '^\.'"

# Alias cat to bat
alias cat='bat'

# Alias grep to ripgrep
alias grep='rg'

# Git aliases
alias gs='git status'
alias gc='git commit -m'
alias gp='git push'
alias ga='git add'
alias gd='git diff'

# Neovim Alias
alias nv='nvim'

# Zig Aliases
alias zb='zig build'

alias update='sudo cachyos-rate-mirrors && sudo pacman -Syu'
alias mirror='sudo cachyos-rate-mirrors'
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'
alias jctl='journalctl -p 3 -xb'

zoxide init fish | source
starship init fish | source
