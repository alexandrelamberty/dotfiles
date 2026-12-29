#!/usr/bin/env bash
# Restart Polybar: the bars top and bottom on the main screen, and the bar side
# on every other screen. i3 runs this when it starts or restarts.

set -euo pipefail

# Lines such as "eDP-1: 1920x1080+0+0 (primary)"
screens=$(polybar --list-monitors)
main=$(awk -F: '/\(primary\)/ { print $1; exit }' <<<"$screens")
main=${main:-${screens%%:*}}

# A bar that is reloading can miss the signal, so repeat it for up to 5 seconds,
# then end what is left.
for ((try = 0; try < 50; try++)); do
  pkill -u "$UID" -x polybar || break
  sleep 0.1
done
pkill -KILL -u "$UID" -x polybar || true

while IFS=: read -r screen _; do
  if [[ $screen == "$main" ]]; then
    MONITOR=$screen polybar -r top &
    MONITOR=$screen polybar -r bottom &
  else
    MONITOR=$screen polybar -r side &
  fi
done <<<"$screens"
