# shellcheck shell=bash

# general
alias src='source ~/.bashrc'
alias c='clear'

# nav
alias ..='cd ..'
alias -- -='cd -'

# apt (Debian/Ubuntu)
alias aptu='sudo apt update && sudo apt upgrade -y'
alias apti='sudo apt install'

# git
alias gs='git status'
alias gd='git diff'
alias ga='git add'
alias gf='git fetch'
alias gpl='git pull'
alias gaa='git add --all'
alias gcm='git commit -m'
alias gps='git push origin main'

# ls
alias ll='ls -la'

# files
alias bat='batcat'

# chmod
alias chmdo='chmod'

# functions
mkcd() {
  mkdir -p -- "$1" && cd -- "$1" || return 1
}

# load custom ~/.bash_aliases.local (if it exists)
if [ -f ~/.bash_aliases.local ]; then
  # shellcheck disable=SC1090
  . ~/.bash_aliases.local
fi
