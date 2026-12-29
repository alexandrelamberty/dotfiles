fzf-man-widget() {
  local cmd
  cmd="$(fzf-man-select)" || return
  [[ -n "$cmd" ]] || return
  if [[ -n ${WIDGET:-} ]]; then
    BUFFER="man $cmd"
    zle end-of-line
  else
    command man "$cmd"
  fi
}
bind_fzf_widget fzf-man-widget '^[m'
