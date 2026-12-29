#!/usr/bin/env bash
# Install the exact plugin revisions used by this Zsh configuration.

set -euo pipefail

PLUGIN_DIR="$HOME/.local/share/zsh/plugins"

declare -Ar PLUGINS=(
  [zsh-autosuggestions]='zsh-users/zsh-autosuggestions 85919cd1ffa7d2d5412f6d3fe437ebdbeeec4fc5'
  [zsh-syntax-highlighting]='zsh-users/zsh-syntax-highlighting 5eb677bb0fa9a3e60f0eff031dc13926e093df92'
  [zsh-autopair]='hlissner/zsh-autopair 449a7c3d095bc8f3d78cf37b9549f8bb4c383f3d'
  [zsh-completions]='zsh-users/zsh-completions 584dfd5d305158b740ca34be39586e4477545f65'
)

usage() {
  cat <<'EOF'
Usage: bootstrap-plugins.sh [--check]

Install or restore the pinned Zsh plugin revisions. --check verifies that the
installed repositories are present at the configured revisions without network access.
EOF
}

check_only=false
case "${1:-}" in
  '') ;;
  --check) check_only=true ;;
  -h|--help) usage; exit 0 ;;
  *) usage >&2; exit 1 ;;
esac

command -v git >/dev/null 2>&1 || {
  printf 'Error: git is required to manage Zsh plugins.\n' >&2
  exit 1
}

mkdir -p "$PLUGIN_DIR"

for name in "${!PLUGINS[@]}"; do
  read -r repo revision <<<"${PLUGINS[$name]}"
  destination="$PLUGIN_DIR/$name"

  if [[ "$check_only" == true ]]; then
    [[ -d "$destination/.git" ]] || {
      printf 'Missing plugin: %s\n' "$name" >&2
      exit 1
    }
    [[ "$(git -C "$destination" rev-parse HEAD)" == "$revision" ]] || {
      printf 'Wrong revision for %s (expected %s).\n' "$name" "$revision" >&2
      exit 1
    }
    continue
  fi

  if [[ -e "$destination" && ! -d "$destination/.git" ]]; then
    printf 'Error: %s exists but is not a Git repository.\n' "$destination" >&2
    exit 1
  fi

  if [[ ! -d "$destination/.git" ]]; then
    git clone "https://github.com/$repo.git" "$destination"
  fi

  git -C "$destination" fetch --quiet origin "$revision"
  git -C "$destination" checkout --quiet --detach "$revision"
  printf 'Installed %s at %s\n' "$name" "$revision"
done
