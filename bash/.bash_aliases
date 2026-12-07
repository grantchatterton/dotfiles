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

# Print command-line editing keystrokes from How Linux Works (Table 2-2).
shortcuts() {
  cat <<'TABLE'
+-----------+---------------------------------------------------+
| Keystroke | Action                                            |
+-----------+---------------------------------------------------+
| CTRL-B    | Move the cursor left                              |
| CTRL-F    | Move the cursor right                             |
| CTRL-P    | View the previous command (or move the cursor up) |
| CTRL-N    | View the next command (or move the cursor down)   |
| CTRL-A    | Move the cursor to the beginning of the line      |
| CTRL-E    | Move the cursor to the end of the line            |
| CTRL-W    | Erase the preceding word                          |
| CTRL-U    | Erase from cursor to beginning of line            |
| CTRL-K    | Erase from cursor to end of line                  |
| CTRL-Y    | Paste erased text (for example, from CTRL-U)      |
+-----------+---------------------------------------------------+
TABLE
}
