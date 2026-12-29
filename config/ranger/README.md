# Ranger

File manager in the terminal. Part of the [dotfiles](../../README.md); it is
linked to `~/.config/ranger`.

## Open it

| From | Key |
| --- | --- |
| i3 | Mod+o |
| Zsh | Ctrl-F; the shell stays in Ranger's last folder. Also in the Alt-Space menu |
| Neovim | `-` |

## Keys

These are ours, or worth knowing. `?` in Ranger lists all of them.

| Key | Does |
| --- | --- |
| Ctrl-F | Finds a file below this folder, with FZF |
| Enter | Opens the file with the first program in `rifle.conf` |
| `r` | Lists every way to open it: VS Code or Thunar for a folder, extract for an archive, wallpaper for a picture |
| `E` | Edits the file |
| `dT` | Moves to the trash, the same one as Thunar |
| `dD` | Deletes for good |

## Files

| File | Holds |
| --- | --- |
| `rc.conf` | Settings that differ from Ranger's defaults |
| `rifle.conf` | Which program opens which file. Others go to `xdg-open` |
| `scope.sh` | The previews. It must never open a window |
| `commands.py` | The FZF search |
| `plugins/ranger_devicons` | The icons: a copy of [ranger_devicons](https://github.com/alexanderjeurissen/ranger_devicons), commit 1bcaff0. They need a Nerd Font |

The `ranger` entry of the Ansible project installs what these files call. A
missing program only makes its preview simpler.
