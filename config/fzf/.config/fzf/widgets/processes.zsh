fzf-ps-widget() {
  # It asks for confirmation, and a widget has no standard input.
  _fzf_run_from_widget fzf-ps
}
bind_fzf_widget fzf-ps-widget '^[k'
