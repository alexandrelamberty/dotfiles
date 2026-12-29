# Keep FZF SSH completion and Zsh's native _ssh completion on the same host list.

__fzf_list_hosts() {
  ssh-list-hosts
}

_fzf_complete_ssh() {
  local -a tokens
  tokens=(${(z)1})

  case ${tokens[-1]} in
    -i|-F|-E)
      _fzf_path_completion "$prefix" "$1"
      ;;
    *)
      local user
      [[ $prefix == *@* ]] && user="${prefix%%@*}@"
      _fzf_complete +m -- "$@" < <(ssh-list-hosts | awk -v user="$user" '{print user $0}')
      ;;
  esac
}

zstyle -e ':completion:*:(ssh|scp|sftp|rsh|rsync):*:hosts' hosts \
  'reply=("${(@f)$(ssh-list-hosts 2>/dev/null)}")'
