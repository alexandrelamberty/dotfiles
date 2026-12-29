#!/usr/bin/env bash
# Rofi script mode that lists the i3 key bindings. A "## text" line in the i3
# configuration describes the bindings directly below it.

set -euo pipefail

# This is a list to read, so choosing a line only closes the menu.
[[ "${ROFI_RETV:-0}" == 0 ]] || exit 0

# The tab stop lines up the descriptions with any font.
printf '\0no-custom\x1ftrue\n\0theme\x1felement-text { tab-stops: [ 180px ]; }\n'
awk '
    # Bindings that share a description become one line: "Mod+1 to 0".
    function show(    last) {
        if (count == 0) return
        if (count > 1) {
            last = keys
            sub(/.*\+/, "", last)
            first = first " to " last
        }
        printf "%s\t%s\n", first, text == "" ? "(no description)" : text
        count = 0
    }
    FNR == 1 { show(); text = "" }
    /^[[:space:]]*bind(sym|code)[[:space:]]/ {
        for (i = 2; $i ~ /^--/; i++);
        keys = $i
        sub(/^\$mod/, "Mod", keys)
        sub(/Mod1/, "Alt", keys)
        if (text == "") show()
        if (count++ == 0) first = keys
        next
    }
    { show(); text = "" }
    /^[[:space:]]*## / { text = $0; sub(/^[[:space:]]*## +/, "", text) }
    END { show() }
' "$HOME"/.config/i3/*.conf
