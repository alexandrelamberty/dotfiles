#!/usr/bin/env bash
# Link the packages listed in this machine's profile into the home folder.

set -euo pipefail

usage() {
  cat <<USAGE
Usage: ${0##*/} [--dry-run] [--backup DIR] [PROFILE]

PROFILE defaults to profiles/profile. It lists one package per line, such as
config/i3 or bin/git. Nothing changes if any package has a conflict.

  --dry-run     check only
  --backup DIR  move files that are in the way to DIR, keeping their paths
USAGE
}

die() { printf 'Error: %s\n' "$1" >&2; exit 1; }

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
profile=profiles/profile
dry_run=false
backup=
while [[ $# -gt 0 ]]; do
  case $1 in
    --dry-run) dry_run=true ;;
    --backup) [[ -n ${2:-} ]] || { usage >&2; exit 2; }; backup=$(realpath -m -- "$2"); shift ;;
    -h|--help) usage; exit 0 ;;
    -*) usage >&2; exit 2 ;;
    *) profile=$1 ;;
  esac
  shift
done

((EUID != 0)) || die 'run this as your own user, not as root'
command -v stow >/dev/null || die 'GNU Stow is required'
[[ -r $profile ]] || die "profile not found: $profile (copy profiles/example to profiles/profile)"

declare -A packages=()
while read -r package _; do
  [[ -z $package || $package == \#* ]] && continue
  [[ $package =~ ^(bin|config|data|hosts)/[A-Za-z0-9][A-Za-z0-9._-]*$ && -d $package ]] || die "unknown package: $package"
  packages[${package%%/*}]+=" ${package#*/}"
done < "$profile"
((${#packages[@]})) || die "no packages in $profile"

# Files in the way: real files where a link should go.
blocking=()
for dir in "${!packages[@]}"; do
  for name in ${packages[$dir]}; do
    while IFS= read -r file; do
      [[ -f $HOME/$file && ! -L $HOME/$file ]] && blocking+=("$file")
    done < <(cd "$dir/$name" && find . -type f \( -path './*/*' -o -name '.*' \) -printf '%P\n')
  done
done
if ((${#blocking[@]})); then
  printf 'In the way: ~/%s\n' "${blocking[@]}"
  [[ -n $backup ]] || die 'nothing was changed; use --backup DIR to move these files aside'
fi
if [[ $dry_run == true && ${#blocking[@]} -gt 0 ]]; then
  printf 'Dry run: %s files would move to %s; nothing was changed.\n' "${#blocking[@]}" "$backup"
  exit 0
fi

# Stow runs once per folder. Moved files go back if its check finds a conflict.
stow_all() {
  local dir
  for dir in bin config data hosts; do
    # shellcheck disable=SC2086
    [[ -z ${packages[$dir]:-} ]] || stow "$@" --restow --dir="$dir" ${packages[$dir]}
  done
}
move_files() {
  local file
  for file in "${blocking[@]}"; do
    mkdir -p -- "$(dirname -- "$2/$file")"
    mv -n -- "$1/$file" "$2/$file"
  done
}
move_files "$HOME" "$backup"
if ! report=$(stow_all --simulate 2>&1); then
  move_files "$backup" "$HOME"
  printf '%s\n' "$report" >&2
  die 'nothing was changed'
fi
if [[ $dry_run == true ]]; then
  printf 'Dry run: no conflicts; nothing was changed.\n'
  exit 0
fi
stow_all

# Check each commit for private data. A linked worktree would change the setting
# of the main checkout, so it is left out.
[[ ! -d .git ]] || git config core.hooksPath .githooks

# Remove dead links to files that were moved or removed in this repository.
while IFS= read -r -d '' link; do
  [[ $(readlink -m -- "$link") != "$PWD"/* ]] || rm -- "$link"
done < <(find "$HOME" -maxdepth 1 -xtype l -print0; find "$HOME/.config" "$HOME/.local" -xtype l -print0 2>/dev/null)

# A theme must exist, because Rofi and Polybar include a file from it.
[[ -e $HOME/.local/state/dotfiles/theme ]] || bin/system/.local/bin/theme tokyo-night-dark
printf 'Linked %s\n' "$(for dir in "${!packages[@]}"; do for name in ${packages[$dir]}; do printf '%s/%s ' "$dir" "$name"; done; done)"
