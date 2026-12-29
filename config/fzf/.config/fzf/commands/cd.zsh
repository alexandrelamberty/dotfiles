# Fuzzy directory selection. This command is safe to call outside ZLE.
fzf-cd() {
  local dir
  local -a exclude_args
  exclude_args=("${(@f)$(_fzf_exclude_args)}")
  if [[ -n "$FZF_FD_COMMAND" ]]; then
    dir="$("$FZF_FD_COMMAND" --type d --hidden "${exclude_args[@]}" . 2>/dev/null \
      | _fzf_with_preview --header='Jump to directory')" || return
  else
    dir="$(find -L . -type d -not -path '*/.git/*' -print 2>/dev/null \
      | sed 's#^./##' | _fzf_with_preview --header='Jump to directory')" || return
  fi
  [[ -n "$dir" ]] || return
  cd -- "$dir"
}
