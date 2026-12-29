fzf-cd-widget() {
  fzf-cd || return
  [[ -n ${WIDGET:-} ]] && zle reset-prompt
}
bind_fzf_widget fzf-cd-widget '^G'
