# Rofi icon bundle

The PNG files in `.local/share/icons/rofi/` are the icon set referenced by
the desktop entries under `data/applications/` and by the Rofi scripts.
All files are 64×64 RGBA PNGs and use the desktop-entry icon name as the
filename.

The bundle includes application icons such as `grafana`, `jellyfin`,
`prometheus`, `qbittorrent`, `youtube`, and system/Rofi icons such as
`system-lock-screen-symbolic`, `network-wireless-symbolic`,
`preferences-system-windows`, `utilities-terminal`, `folder`, and
`applications-graphics`.

Where Debian did not provide a matching icon, the PNG is a neutral fallback
so every desktop entry still has a valid asset. Replace those files later with
custom artwork without changing the `.desktop` files.

## Menu icons

`hicolor/scalable/apps/menu-*.svg` are the icons of the Rofi system and Tmux
menus. They have their own background, so they stay readable on every theme.
