# -------------------------------------------------------------------
# 6) FZF TMUX: session switcher
# -------------------------------------------------------------------
# Open a session, close one, or create one by typing its name.
fzf-tmux-session() {
  _has tmux || { print -u2 'tmux not found'; return 1; }

  local answer code
  local -a lines
  answer="$(tmux-list-sessions | fzf --print-query --prompt='tmux❯ ' \
    --header='Enter opens it   Ctrl-X closes it   Alt-Enter creates what you typed' \
    --preview='tmux capture-pane -ep -t "="{}":"' \
    --bind='ctrl-x:execute-silent(tmux-kill-session {})+reload(tmux-list-sessions)' \
    --bind='alt-enter:print-query')"
  code=$?
  # 1 means that no session has the typed name, so it is a new one.
  (( code <= 1 )) || return $code

  # The typed text, then the chosen session.
  lines=("${(@f)answer}")
  [[ -n "${lines[-1]}" ]] || return 0
  tmux-attach-session --create "${lines[-1]}"
}
