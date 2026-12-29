#!/usr/bin/env zsh

# Shared FZF options. File previews are delegated to the fzf-owned
# `fzf-preview` command so FZF can run them from a clean child shell.

typeset -g FZF_STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/fzf"
if [[ ! -d "$FZF_STATE_DIR" ]]; then
  mkdir -p "$FZF_STATE_DIR" 2>/dev/null && chmod 700 "$FZF_STATE_DIR"
fi
export FZF_HISTORY_FILE="$FZF_STATE_DIR/history"
[[ -e "$FZF_HISTORY_FILE" ]] && chmod 600 "$FZF_HISTORY_FILE" 2>/dev/null

export FZF_DEFAULT_OPTS="
  --height 80%
  --layout=reverse
  --border=none
  --border-label=' FZF '
  --border-label-pos=2
  --prompt='❯ '
  --marker='✓ '
  --pointer='▶'
  --separator='─'
  --scrollbar='│'
  --ansi
  --info=inline
  --cycle
  --tabstop=4
  --history=$FZF_HISTORY_FILE
  --preview-window=right,60%,border-left
  --bind=ctrl-f:page-down,ctrl-b:page-up
  --bind=alt-j:down,alt-k:up
  --bind=alt-u:half-page-up,alt-d:half-page-down
  --bind=ctrl-s:toggle-sort
  --bind=ctrl-/:toggle-preview
  --bind=alt-w:toggle-preview-wrap
"
#  --bind=ctrl-y:accept-print

# Keep searches usable in large development and infrastructure trees.
typeset -ga FZF_SEARCH_EXCLUDES
FZF_SEARCH_EXCLUDES=(.git .cache .venv node_modules vendor target dist build .terraform)

# Debian names the fd command fdfind. Empty when neither is installed.
typeset -g FZF_FD_COMMAND=
if _has fd; then
  FZF_FD_COMMAND=fd
elif _has fdfind; then
  FZF_FD_COMMAND=fdfind
fi

# Default file source. FZF controls bindings and layout through
# FZF_DEFAULT_OPTS; this value must contain only the producer command.
if [[ -n "$FZF_FD_COMMAND" ]]; then
  export FZF_DEFAULT_COMMAND="$FZF_FD_COMMAND"' --type f --strip-cwd-prefix --hidden --exclude .git --exclude .cache --exclude .venv --exclude node_modules --exclude vendor --exclude target --exclude dist --exclude build --exclude .terraform'
  export FZF_ALT_C_COMMAND="$FZF_FD_COMMAND"' --type d --strip-cwd-prefix --hidden --exclude .git --exclude .cache --exclude .venv --exclude node_modules --exclude vendor --exclude target --exclude dist --exclude build --exclude .terraform'
else
  export FZF_DEFAULT_COMMAND='find . \( -name .git -o -name .cache -o -name .venv -o -name node_modules -o -name vendor -o -name target -o -name dist -o -name build -o -name .terraform \) -prune -o -type f -print | sed "s#^./##"'
  export FZF_ALT_C_COMMAND='find . \( -name .git -o -name .cache -o -name .venv -o -name node_modules -o -name vendor -o -name target -o -name dist -o -name build -o -name .terraform \) -prune -o -type d -print | sed "s#^./##"'
fi

# Preview file content using bat (https://github.com/sharkdp/bat)
export FZF_CTRL_T_OPTS='
  --walker-skip .git,node_modules,target
  --preview "fzf-preview {}"'

# Print tree structure in the preview window
export FZF_ALT_C_OPTS="
  --walker-skip .git,node_modules,target
  --color 'fg:#bbccdd,fg+:#ddeeff,bg:#334455,preview-bg:#223344,border:#778899'
  --preview 'fzf-preview {}'"

# Trigger FZF completion when ** is followed by <TAB>, e.g. `cd **<TAB>`.
export FZF_COMPLETION_TRIGGER='**'
export FZF_COMPLETION_DIR_COMMANDS="cd pushd rmdir tree"


# Preview command shared by Ctrl-T, Alt-C, and custom widgets.
export FZF_PREVIEW_CMD='fzf-preview {}'
