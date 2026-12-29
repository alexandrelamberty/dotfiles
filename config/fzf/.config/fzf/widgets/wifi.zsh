fzf-wifi-widget() {
  fzf-wifi
  [[ -n ${WIDGET:-} ]] && zle reset-prompt
}
bind_fzf_widget fzf-wifi-widget '^[w'
