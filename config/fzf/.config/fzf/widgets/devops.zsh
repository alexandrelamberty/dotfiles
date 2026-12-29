fzf-docker-widget() {
  local id
  id="$(fzf-docker)" || return
  [[ -n "$id" ]] && LBUFFER+="$id"
}
bind_fzf_widget fzf-docker-widget '^[o'

fzf-kube-context-widget() {
  local context
  context="$(fzf-kube-context)" || return
  [[ -n "$context" ]] && LBUFFER+="$context"
}
bind_fzf_widget fzf-kube-context-widget '^[x'

fzf-systemd-widget() {
  local unit
  unit="$(fzf-systemd-unit)" || return
  [[ -n "$unit" ]] && LBUFFER+="$unit"
}
bind_fzf_widget fzf-systemd-widget '^[y'
