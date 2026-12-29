# Device exceptions

Everything is shared by default. A folder here is only for a device that needs
something different, and a device without a folder works as it is.

Each folder is a Stow package that mirrors the home folder. Shared files already
read these optional files:

| File | For |
| --- | --- |
| `.config/alacritty/local.toml` | Font size and other values from `defaults.toml` |
| `.config/i3/host.conf` | Workspace placement, extra startup programs |
| `.config/zsh/local.zsh` | Paths and variables |

- **Add a device:** nothing here, unless it needs an exception. Then create
  `hosts/<inventory name>` with only the files that differ.
- **Remove a device:** delete its folder.
