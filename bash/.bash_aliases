# shellcheck shell=bash

# Shell / Config ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias src='source ~/.bashrc'
alias c='clear'
alias alsl='als --local'
alias chmdo='chmod' # typo fix

als() {
  local f="$HOME/.bash_aliases"
  if [[ ${1:-} == "--local" ]]; then
    f="$HOME/.bash_aliases.local"
  fi

  if command -v micro >/dev/null; then
    micro "$f"
  elif command -v nano >/dev/null; then
    nano "$f"
  else
    echo "ERROR: No editor found!" >&2
    return 1
  fi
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

# Navigation ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias ..='cd ..'
alias -- -='cd -'
alias projects='cd ~/projects'
alias pro='projects'
alias ws='workspace'

mkcd() {
  if (($# != 1)); then
    echo "Usage: mkcd <DIR>" >&2
    return 1
  fi

  mkdir -p -- "$1" && cd -- "$1" || return
}

# Wipes ~/workspace, then cd's into it.
workspace() {
  mkdir -p ~/workspace && cd ~/workspace || return
  find ~/workspace -mindepth 1 -delete
}

# Files / Disk ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias ll='ls -la'
alias llmb='ls -la --block-size=MB'
alias bat='batcat'
alias dfh='df -h'
alias cpsa='cp --sparse=always'
alias cpsn='cp --sparse=never'
alias fa='fallocate'

zeros() {
  if (($# != 2)); then
    echo "Usage: zeros <FILENAME> <COUNT>" >&2
    return 1
  fi

  dd if=/dev/zero of="$1" bs=1M count="$2"
}

# Search ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias f='find'
alias g='grep'

# Git ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias gs='git status'
alias gd='git diff'
alias ga='git add'
alias gaa='git add --all'
alias gcm='git commit -m'
alias gf='git fetch'
alias gpl='git pull'
alias gps='git push origin main'

# Packages (apt: Debian/Ubuntu) ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias aptu='sudo apt update && sudo apt upgrade -y'
alias apti='sudo apt install'

# QEMU Images ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
alias qico='qemu-img convert'
alias qicr='qemu-img create'
alias qii='qemu-img info'
alias qir='qemu-img resize'
