fzf-ssh-widget() {
  local host
  host="$(fzf-ssh-select)" || return
  [[ -n "$host" ]] || return
  BUFFER="ssh ${(q)host}"
  zle end-of-line
}
bind_fzf_widget fzf-ssh-widget '^[s'
