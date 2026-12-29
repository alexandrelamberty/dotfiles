# FZF-backed implementations for public bin commands that should keep their
# executable names while keeping picker logic in the FZF package.

# Choose an action of the project. Prints the key that closed the list, then the
# tool, the name and the folder of the action. project-run does the rest.
fzf-project-action() {
  local actions warnings header='Enter runs it   Alt-E edits it first' keys=alt-e
  local -a colour
  warnings="$(mktemp)" || return
  actions="$(project-actions 2>"$warnings")"
  if [[ "$FZF_PROJECT_PANE" == true ]]; then
    header='Enter: pane below   Alt-Enter: own window   Alt-E: edit first'
    keys=alt-enter,alt-e
  fi
  [[ ! -s "$warnings" ]] || header+=$'\n'"$(<"$warnings")"
  command rm -f -- "$warnings"

  if [[ -z "$actions" ]]; then
    print -u2 -- "No Make targets, package.json scripts or Taskfile tasks from here up to the top of the repository."
    [[ "$header" != *$'\n'* ]] || print -u2 -- "${header#*$'\n'}"
    return 1
  fi

  # Fields 1 to 3 are the answer, field 4 is what the list shows.
  print -r -- "$actions" | awk -F '\t' -v OFS='\t' '{
    print $1, $2, $4, sprintf("\033[34m%-5s\033[0m %-22s %s", $1, $2, $3)
  }' | fzf --delimiter='\t' --with-nth=4 --prompt='action❯ ' --header="$header" --expect="$keys" \
    | cut -f1-3
  local code=$pipestatus[3]
  # Enter without a match is the same as leaving the list.
  (( code != 1 )) || code=130
  return $code
}

fzf-tmux-kill-session() {
  _has tmux || return

  local session
  session="$(tmux-list-sessions | fzf --prompt='Kill tmux session > ')" || return
  [[ -n "$session" ]] && tmux-kill-session "$session"
}
