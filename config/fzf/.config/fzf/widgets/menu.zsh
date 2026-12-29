# Menu of the tools listed in ~/.config/fzf/tools (Alt-Space).
fzf-menu-widget() {
  local run
  run="$(awk -F '|' '
    /^[[:space:]]*(#|$)/ { next }
    { for (i = 1; i <= 4; i++) gsub(/^[[:space:]]+|[[:space:]]+$/, "", $i)
      printf "%s\t%-8s %-35s %s\n", $4, $1, $2, $3 }
  ' "$HOME/.config/fzf/tools" \
    | fzf --delimiter='\t' --with-nth=2.. --prompt='tools❯ ' \
    | cut -f1)"
  zle reset-prompt
  [[ -n "$run" ]] || return 0

  if (( $+widgets[$run] )); then
    zle "$run"
    zle reset-prompt
  else
    _fzf_run_from_widget "$run"
  fi
}
bind_fzf_widget fzf-menu-widget '^[ '
