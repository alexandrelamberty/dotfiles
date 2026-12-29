# -------------------------------------------------------------------
# 2) FZF MAN: fuzzy man pages with preview
# -------------------------------------------------------------------
fzf-man-select() {
  local page
  page="$(
    man -k . 2>/dev/null \
    | sort -u \
    | fzf --ansi \
        --prompt='man❯ ' \
        --preview='echo {} | awk "{print \$1}" | xargs -r man | col -bx | sed -n "1,120p"' \
        --preview-window=right,70%,border-left
  )" || return

  local cmd
  cmd="$(echo "$page" | awk '{print $1}')"
  [[ -n "$cmd" ]] || return
  print -r -- "$cmd"
}

fzf-man() {
  local cmd
  cmd="$(fzf-man-select)" || return
  [[ -n "$cmd" ]] && command man "$cmd"
}
