#!/usr/bin/env zsh
# ~/.zshenv
# ZSH Environment Variables

# XDG Base Directories
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}" # https://gitlab.freedesktop.org/xdg/xdg-specs/-/issues/63

# Environment
export BROWSER="${BROWSER:-brave-browser}"
export TERMINAL="${TERMINAL:-alacritty}"
export EDITOR="${EDITOR:-nvim}"

if [[ -x /usr/share/source-highlight/src-hilite-lesspipe.sh ]]; then
  export LESSOPEN='| /usr/share/source-highlight/src-hilite-lesspipe.sh %s'
fi

export LESS="${LESS:--R}" # Get color support for 'less'
export MANWIDTH="${MANWIDTH:-999}"
export MANPAGER="${MANPAGER:-nvim +Man!}"
export COLORTERM="${COLORTERM:-truecolor}"

# Leave GOROOT to the installed Go toolchain. Put user-installed Go commands
# alongside other user executables.
export GOBIN="${GOBIN:-$XDG_BIN_HOME}"

export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/platform-tools


# Rust programs, when rustup installed them
if [[ -r "$HOME/.cargo/env" ]]; then
  source "$HOME/.cargo/env"
fi
