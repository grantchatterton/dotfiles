# shellcheck shell=bash disable=SC1090,SC1091

# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
*i*) ;;
*) return ;;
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

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
xterm-color | xterm-kitty | *-256color) color_prompt=yes ;;
esac

if [ -n "$SSH_CONNECTION" ] || [ -n "$container" ] || [ "$EUID" -eq 0 ]; then
  host_display='@\h'
else
  host_display=''
fi

if [ "$color_prompt" = yes ]; then
  if [ "$EUID" -eq 0 ]; then
    user_color='\[\033[1;31m\]' # red
  elif [ "${USER:-$(id -un)}" = grant ]; then
    user_color='\[\033[1;32m\]' # green
  else
    user_color='\[\033[1;33m\]' # yellow
  fi

  PS1="${user_color}\u${host_display}\[\033[00m\] \[\033[01;36m\]\w\[\033[00m\] \\$ "
else
  PS1="\u${host_display} \w \\$ "
fi
unset color_prompt host_display user_color

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm* | rxvt*)
  PS1="\[\e]0;\u@\h: \w\a\]$PS1"
  ;;
*) ;;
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

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.
if [ -f ~/.bash_aliases ]; then
  . ~/.bash_aliases
fi

if [ -f ~/.bash_aliases.local ]; then
  . ~/.bash_aliases.local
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

if [ -f ~/.bashrc.local ]; then
  . ~/.bashrc.local
fi
