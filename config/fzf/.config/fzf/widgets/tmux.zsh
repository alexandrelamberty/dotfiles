fzf-tmux-session-widget() {
  # A widget has no standard input, and Tmux needs the terminal to attach. It
  # does not accept /dev/tty, only the real name.
  fzf-tmux-session <"$TTY"
  [[ -n ${WIDGET:-} ]] && zle reset-prompt
}
bind_fzf_widget fzf-tmux-session-widget '^[t'
