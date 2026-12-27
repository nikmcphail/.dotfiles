# Greeting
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

# Initialize Zsh completion system
zmodload zsh/complist
autoload -Uz compinit
compinit
zstyle ':completion:*' menu select

# Complete full relative paths across all git commands (ga, gd, checkout, restore, etc.)
_git_files () {
    local -a git_files
    git_files=(${(f)"$(git ls-files -c -o --exclude-standard 2>/dev/null)"})
    _describe -t files 'git file' git_files && return 0
}

__git_modified_files () {
    local -a status_files
    status_files=(${(f)"$(git status --porcelain 2>/dev/null | cut -c4-)"})
    _describe -t status_files 'changed file' status_files && return 0
}

__git_other_files () { }
__git_cached_files () { __git_modified_files }
__git_deleted_files () { __git_modified_files }
__git_changed_in_working_tree_files () { __git_modified_files }

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^O' edit-command-line

bindkey ' ' magic-space

bindkey -M viins -r '^['

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(fzf --zsh)"

export FZF_DEFAULT_OPTS='
  --layout=reverse
'

# Options
setopt append_history
setopt share_history
setopt hist_ignore_dups
setopt hist_expire_dups_first
setopt hist_find_no_dups
setopt hist_reduce_blanks
setopt no_beep
setopt inc_append_history

# History
HISTFILE=${HOME}/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000
bindkey '^K' up-line-or-history
bindkey '^J' down-line-or-history

# Deja: remap suggestion picker from Tab to Ctrl+Space (^@)
export DEJA_CYCLE_KEY='^@'

if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
  source "$HOME/.local/share/deja/init.zsh"
else
  eval "$(deja init zsh)"
fi

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

zinit light zsh-users/zsh-syntax-highlighting

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk
