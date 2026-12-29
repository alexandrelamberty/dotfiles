# -------------------------------------------------------------------
# 7) FZF RG: ripgrep + fzf, live grep
# -------------------------------------------------------------------
fzf-rg() {
  _has rg || { echo "ripgrep (rg) not found" >&2; return 1; }

  # A tab between file, line, column and text, because a file name may hold a ":".
  local rg_command="rg --column --line-number --no-heading --color=always --smart-case --field-match-separator '\\t'"
  local result
  result="$(
    eval "$rg_command ''" 2>/dev/null \
      | fzf --ansi \
            --prompt='rg❯ ' \
            --header='Type to search (ripgrep)' \
            --bind="change:reload:$rg_command {q} || true" \
            --delimiter='\t' \
            --preview='fzf-preview {1} --highlight-line {2}' \
            --preview-window='right,70%,border-left,+{2}/2'
  )" || return

  local file line
  file="$(cut -f1 <<< "$result")"
  line="$(cut -f2 <<< "$result")"

  local editor=${EDITOR:-${VISUAL:-vi}}
  if [[ "$editor" == *' '* ]]; then
    command sh -c "$editor \"+\$1\" \"\$2\"" sh "$line" "$file"
  else
    command "$editor" "+${line}" "$file"
  fi
}
