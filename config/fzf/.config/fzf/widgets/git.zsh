fzf-git-files-widget() {
  local out
  out="$(fzf-git-files)" || return
  [[ -n "$out" ]] || return
  LBUFFER+="$out"
}
bind_fzf_widget fzf-git-files-widget '^[g'
