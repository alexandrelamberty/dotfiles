# List available WIFI and connection.
# 
# Script that  list available wifi network using and allow user to connect to
# it.
#
# Author: Alexandre Lamberty <mail@alexandrelamberty.com>
# Copyright (c) 2024 Alexandre Lamberty <https://alexandrelamberty.com/>
# License: MIT
# Version: 0.0.1

fzf-wifi() {
  _has nmcli || { print -u2 'nmcli not found'; return 1; }
  _has wifi-list && _has wifi-connect || { print -u2 'wifi-list or wifi-connect not found'; return 1; }
  # Each line is the security, a tab and the name; only the name is shown.
  wifi-list \
    | fzf \
    --delimiter='\t' \
    --with-nth=2.. \
    --bind 'enter:become(wifi-connect {s2..})' \
    --header='Select WIFI network to connect to' \
    --preview 'printf "SSID: %s\n" {s2..}' \
    --preview-window=down:3:hidden
}
