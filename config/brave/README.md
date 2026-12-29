# Brave

Starts Brave with GNOME Keyring, so its cookies and passwords are encrypted with
a key from the keyring. Outside GNOME and KDE, Brave does not use the keyring by
itself.

- `~/.local/bin/brave-browser`: for the terminal, `$BROWSER` and scripts
- `~/.local/share/applications/brave-browser.desktop`: for Rofi and links. It is
  a copy of the file from the Brave package, with the option added.
