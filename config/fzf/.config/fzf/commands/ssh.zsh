# Fuzzy SSH host selector (Alt-S).

fzf-ssh-select() {
  local host
  host="$(ssh-list-hosts | fzf --prompt='ssh❯ ' --header='Select SSH host')" || return

  [[ -n "$host" ]] || return
  print -r -- "$host"
}

fzf-ssh() {
  local host
  host="$(fzf-ssh-select)" || return
  [[ -n "$host" ]] && command ssh "$host"
}
