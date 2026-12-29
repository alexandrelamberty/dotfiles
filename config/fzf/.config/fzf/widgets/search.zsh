fzf-rg-widget() {
  fzf-rg
  [[ -n ${WIDGET:-} ]] && zle reset-prompt
}
bind_fzf_widget fzf-rg-widget '^[r'
