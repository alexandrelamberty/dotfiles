fzf-drives-widget() {
  local device
  device="$(fzf-drive)" || return
  [[ -n "$device" ]] || return
  if [[ -n ${WIDGET:-} ]]; then
    LBUFFER+="/dev/${device%% *}"
  else
    print -r -- "/dev/${device%% *}"
  fi
}
bind_fzf_widget fzf-drives-widget '^[d'
