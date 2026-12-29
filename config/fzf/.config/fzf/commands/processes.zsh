# -------------------------------------------------------------------
# 3) FZF PS: fuzzy process killer
# -------------------------------------------------------------------
fzf-ps() {
  local selected
  selected="$(
    ps -u "$USER" -o pid=,ppid=,stat=,%cpu=,%mem=,lstart=,command= \
      | fzf --ansi --multi \
          --prompt='kill❯ ' \
          --header='Select user process(es); TAB marks, ENTER confirms' \
          --preview='ps -p {1} -o pid,ppid,user,stat,lstart,cmd' \
          --preview-window=down,6,border-top
  )" || return

  local pid reply command_line line
  while IFS= read -r line; do
    pid="$(print -r -- "$line" | awk '{print $1}')"
    [[ "$pid" == <-> ]] || continue
    command_line="$(ps -p "$pid" -o comm= 2>/dev/null)"
    [[ -n "$command_line" ]] || continue
    print -r -- "PID $pid: $command_line"
  done <<< "$selected"

  print -n "Send TERM to the listed process(es)? [y/N] "
  read -r reply
  [[ "$reply" == [Yy] ]] || return 0
  while IFS= read -r pid; do
    [[ "$pid" == <-> ]] && kill -TERM -- "$pid" 2>/dev/null
  done < <(print -r -- "$selected" | awk '{print $1}')
}
