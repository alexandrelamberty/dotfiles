# -------------------------------------------------------------------
# 5) FZF GIT: common git fuzzy helpers
# -------------------------------------------------------------------

# 5.1 Files in repo (tracked + untracked)
fzf-git-files() {
  _has git || return
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || return

  local file
  file="$(
    git ls-files --cached --others --exclude-standard \
      | fzf --multi \
          --prompt='git-files❯ ' \
          --preview='
            fzf-preview {}
          ' \
          --bind='enter:accept'
  )" || return

  local -a files
  files=("${(@f)file}")
  printf '%q ' "${files[@]}"
  printf '\n'
}

# 5.2 Switch branch
fzf-git-branch() {
  _has git || return
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { print -u2 'Not in a Git repository.'; return 1; }

  local branch dirty
  branch="$(
    {
      git for-each-ref --format='local %(refname:short)' refs/heads
      git for-each-ref --format='remote %(refname:short)' refs/remotes \
        | sed '/remote origin\/HEAD ->/d'
    } \
      | fzf \
            --prompt='git-branch❯ ' \
            --with-nth=2.. \
            --preview='branch={2..}; git log -n 15 --color=always --pretty=oneline --abbrev-commit "$branch" --' \
            --preview-window=right,70%,border-left
  )" || return 130

  [[ -n "$branch" ]] || return
  dirty="$(git status --porcelain 2>/dev/null)"
  if [[ -n "$dirty" ]]; then
    print -u2 'Warning: working tree has uncommitted changes.'
    read -r "REPLY?Continue switching branches? [y/N] "
    [[ "$REPLY" == [Yy] ]] || return 0
  fi
  if [[ "$branch" == local\ * ]]; then
    git switch -- "${branch#local }"
  else
    git switch --track "${branch#remote }"
  fi
}

# 5.3 Fuzzy git log -> copy sha or show diff
fzf-git-log() {
  _has git || return
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || return

  local line sha
  line="$(
    git log --graph --color=always --abbrev-commit \
            --format='%C(auto)%h%d %s %C(240)%cr %C(250)%an' \
    | fzf --ansi --no-sort --reverse --tiebreak=index \
          --prompt='git-log❯ ' \
          --preview='echo {} | grep -oE "[a-f0-9]{7,}" | head -1 | xargs -r git show --color=always | sed -n "1,200p"' \
          --preview-window=right,70%,border-left
  )" || return

  sha="$(echo "$line" | grep -oE '[a-f0-9]{7,}' | head -1)"
  [[ -n "$sha" ]] || return
  print -r -- "$sha"
}
