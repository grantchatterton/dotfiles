# shellcheck shell=bash disable=SC1090,SC1091

# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
  *i*) ;;
    *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
  debian_chroot=$(cat /etc/debian_chroot)
fi

__prompt_color=0
if command -v tput >/dev/null && tput setaf 1 >&/dev/null; then
  __prompt_color=1
fi

__build_prompt() {
  local exit_code=$?
  local deb_chroot="${debian_chroot:+($debian_chroot)}"
  local host=''
  if [ -n "${SSH_CONNECTION:-}" ] || [ "$EUID" -eq 0 ]; then
    host='@\h'
  fi

  if [ "$__prompt_color" -eq 1 ]; then
    local reset='\[\e[0m\]'
    local red='\[\e[1;31m\]'
    local green='\[\e[1;32m\]'
    local yellow='\[\e[1;33m\]'
    local cyan='\[\e[1;36m\]'

    local user_color=$yellow
    if [ "$EUID" -eq 0 ]; then
      user_color=$red
    elif [ "$USER" = grant ]; then
      user_color=$green
    fi

    local exit_status_display=''
    if [ "$exit_code" -ne 0 ]; then
      exit_status_display=" ${red}[${exit_code}]${reset}"
    fi

    PS1="${deb_chroot}${user_color}\u${host}${reset} ${cyan}\w${reset}${exit_status_display} \\$ "
  else
    PS1="${deb_chroot}\u${host} \w \\$ "
  fi

  case "$TERM" in
    xterm*|rxvt*) PS1="\[\e]0;${deb_chroot}\u@\h: \w\a\]$PS1" ;;
  esac
}

# Keep whatever PROMPT_COMMAND already had
case ";${PROMPT_COMMAND:-};" in
  *";__build_prompt;"*) ;;
  *) PROMPT_COMMAND="__build_prompt${PROMPT_COMMAND:+;$PROMPT_COMMAND}" ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
  # shellcheck disable=SC2015
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
  alias ls='ls --color=auto'
  alias dir='dir --color=auto'
  alias vdir='vdir --color=auto'

  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
#alias ll='ls -l'
#alias la='ls -A'
#alias l='ls -CF'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
  . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# gpg
GPG_TTY=$(tty)
export GPG_TTY

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bun
export BUN_INSTALL="$HOME/.bun"
if [ -d "$BUN_INSTALL/bin" ]; then
  export PATH="$BUN_INSTALL/bin:$PATH"
fi

# load custom ~/.bashrc.local (if it exists) for machine/user specific stuff
if [ -f ~/.bashrc.local ]; then
  . ~/.bashrc.local
fi
