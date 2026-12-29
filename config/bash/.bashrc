# ~/.bashrc

# Initialize variables for non-login bash shells
[[ $- != *i* ]] && return # If not running interactively, don't do anything

# Completion
eval "$(gh completion -s bash)"

# Get color support for 'less'
export LESS="--RAW-CONTROL-CHARS"

# Use colors for less, man, etc.
[[ -f ~/.LESS_TERMCAP ]] && . ~/.LESS_TERMCAP

# Terminal Colors
eval $(dircolors -b ~/.dir_colors)

# Options
#shopt -s autocd # Allow accessing a directory  without cd
shopt -s extglob #

# Prompt
#export PS1='\[\033[0;34m\]\W \[\033[0;33m\]$\[\033[00m\] '
#export PS1='\[\033[0;34m\]\W \[\033[0;33m\]$\[\033[00m\] '
#PS1='\u@\h \W\$ '
export PS1="\[\033[0;34m\]\W\$(parse_git_branch)\$(add_venv_info)\[\033[0;33m\] $\[\033[00m\] "

# Virtual ENV stuff
add_venv_info() {
  if [ -z "$VIRTUAL_ENV_DISABLE_PROMPT" ]; then
    VIRT_ENV_TXT=""
    if [ "x" != x ]; then
      VIRT_ENV_TXT=""
    else
      if [ "$(basename \"$VIRTUAL_ENV\")" = "__" ]; then
        # special case for Aspen magic directories
        # see http://www.zetadev.com/software/aspen/
        VIRT_ENV_TXT="[$(basename $(dirname \"$VIRTUAL_ENV\"))]"
      elif [ "$VIRTUAL_ENV" != "" ]; then
        VIRT_ENV_TXT="($(basename \"$VIRTUAL_ENV\"))"
      fi
    fi
    if [ "${VIRT_ENV_TXT}" != "" ]; then
      echo ${VIRT_ENV_TXT}" "
    fi
  fi
}

parse_git_branch() {
  git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/[\1]/'
}

# Accesing nested directory
CDPATH=".:~:~/projects:~/documents:~/documents/notes"

# Export variables
export EDITOR="vim"
export GOPATH="$HOME/.go"

# Export paths
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/bin/scripts:$PATH"
export PATH="$HOME/.gem/ruby/2.7.0/bin:$PATH"
export PATH="$PATH:/usr/local/go/bin" # Go language
export PATH="$PATH:$HOME/.rvm/bin"    # Ruby
export PATH="$HOME/Softwares/flutter/bin:$PATH"
export PATH="$HOME/.config/composer/vendor/bin:$PATH"
export PATH="$HOME/.composer/vendor/bin:$PATH"
export PATH="$HOME/.config/nvim/utils/bin:$PATH"
export PATH=$HOME/.config/nvcode/utils/bin:$PATH
export DENO_INSTALL="$HOME/.deno"
export PATH="$DENO_INSTALL/bin:$PATH"
PATH="$HOME/perl5/bin${PATH:+:${PATH}}"
export PATH
export PATH="$HOME/.symfony/bin:$PATH"
# Ruby
[[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm" # Load RVM into a shell session *as a function*

# ------------------------------------------------------------------------------
# Aliases
# ------------------------------------------------------------------------------

# Bash
alias br='source ~/.bashrc'
alias bpr='su - "$USER"'
alias rxrdb='xrdb -load ~/.Xresources'

# File system
alias ls='ls --color=auto'
alias la='ls -a --color=auto'
alias lh='ls -d .?*'
alias trees='tree -L 2'

# Network
# Hosts on the network of the default route
scan() {
  local device
  device=$(ip -4 route show default | awk '{ print $5; exit }')
  sudo nmap -sn "$(ip -4 route show dev "$device" scope link | awk '{ print $1; exit }')"
}
alias whouse="sudo ss -lptn 'sport = :80'"
alias whouseport='f(){sudo ss -lptn "sport = :'$1'"; unset -f f;};f'

# Data
alias ideas='vim ~/documents/ideas/ideas.yml'
alias logs='vim ~/documents/logs/logs.yml'
alias todos='vim ~/documents/todos/todos.yml'
alias topics='vim ~/documents/topics/topics.yml'

# Utils
alias yta="youtube-dl --add-metadata -xic" # Download audio only
alias yt="youtube-dl --add-metadata -ic"   # Download video link

# Tmux
alias tkill='tmux kill-session -t '$1''
alias tls='tmux ls'
