# Greeting (runs once on interactive shell startup)
if [[ -o interactive ]]; then
    fastfetch
fi

# Environment variables
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export EDITOR="nvim"

# Add directories to PATH (without duplicates)
typeset -U path
path=("$HOME/.local/bin" "$HOME/.cargo/bin" $path)
export PATH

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

# System & CachyOS aliases
alias update='sudo cachyos-rate-mirrors && sudo pacman -Syu'
alias mirror='sudo cachyos-rate-mirrors'
alias cleanup='sudo pacman -Rns $(pacman -Qtdq)'
alias jctl='journalctl -p 3 -xb'

# Initialize Zoxide and Starship (must stay near the bottom)
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"

if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
  source "$HOME/.local/share/deja/init.zsh"
else
  eval "$(deja init zsh)"
fi
