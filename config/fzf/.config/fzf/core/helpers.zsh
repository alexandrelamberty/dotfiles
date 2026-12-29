#!/usr/bin/env zsh

# Helper function to check if a command exists
_has() { command -v "$1" >/dev/null 2>&1; }

_fzf_exclude_args() {
  local exclude
  for exclude in ${FZF_SEARCH_EXCLUDES:-}; do
    print -r -- "--exclude=$exclude"
  done
}

# Helper: run fzf with a smart preview (file vs dir)
_fzf_with_preview() {
  fzf --preview "$FZF_PREVIEW_CMD" "$@"
}


# Run a command from a widget as if it were typed, so that it has the terminal.
# The text on the line comes back at the next prompt. The space keeps the command
# out of the history.
_fzf_run_from_widget() {
  zle push-line
  BUFFER=" $1"
  zle accept-line
}

# Bind a widget in every keymap, as FZF does with its own keys. Then it does not
# matter whether Vim mode is set before or after this configuration.
bind_fzf_widget() {
  (( FZF_ZLE_AVAILABLE )) || return 0
  zle -N "$1"
  local keymap
  for keymap in emacs viins vicmd; do
    bindkey -M "$keymap" "$2" "$1"
  done
}
