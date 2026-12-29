![dotfiles: one keyboard-driven desktop, on every machine](docs/images/banner.png)

My Linux desktop: i3, Polybar, Rofi, Tmux, FZF, Ranger and Neovim, with one set
of colours and one set of habits. The letters `h` `j` `k` `l` move around
in i3, Tmux, Neovim and Ranger, and each of them can list its own keys.

[Tour](#tour) · [Workflow](#workflow) · [Themes](#themes) ·
[All keys](docs/keys.md) · [The Ansible project](#the-ansible-project) ·
[Install](#install-a-machine)

## Tour

![The desktop, with notes that show the main keys of i3, Tmux, Ranger, FZF and Polybar](docs/images/desktop.png)

Windows are tiled and flat: no gaps and no shadows. The bars show what
matters now: a module with nothing to say is hidden.

### Rofi: open anything

![The system menu of Rofi, with the keys of the other menus](docs/images/rofi.png)

One look for every menu: applications, web pages, SSH hosts, Tmux sessions,
Bluetooth, notifications and system commands.

### Tmux: one session per project

![The project actions of Tmux in a popup, with the main keys](docs/images/tmux.png)

Popups open on top of the work and leave it as it was. This one lists what the
project can do, from its Makefile, `package.json` or Taskfile.

### FZF: find it by typing

![A file search with a preview, with the main keys of FZF](docs/images/fzf.png)

Files, folders, text, history, branches and processes, straight from the
command line.

### Neovim and Ranger: files

![Neovim with its file tree next to Ranger, with their main keys](docs/images/files.png)

Neovim has a tree at the side and opens Ranger with `-`. Ranger previews a file
before you open it.

## Workflow

| I want to | Keys |
| --- | --- |
| Start on a project | `Mod+t`, then choose a session or type a new name |
| Find a file and edit it | Type `nvim`, a space, then `Ctrl+T`. In Neovim, `Space f f` |
| Run a build or the tests | `Ctrl+Space` `Ctrl+r`, and `Ctrl+Space` `r` to run it again |
| Review and commit | `Ctrl+Space` `g` opens Lazygit |
| Try something quickly | `Ctrl+Space` `t` shows the scratch terminal |
| Connect to a server | `Mod+s` |
| Look up a key | `Mod+F1` in i3, `Ctrl+Space` `Space` in Tmux, `Alt+Space` in the shell |

Mod is the Windows key. [All keys](docs/keys.md) has the complete list.

## Themes

![The same desktop in six themes](docs/images/themes.png)

```bash
theme                    # choose from a list
theme tokyo-night-dark
theme toggle             # light or dark
```

`~/.local/state/dotfiles/theme` is a link to the active folder in `themes/`.
Every application includes its colours from there. To add a theme, copy a folder
as `themes/<name>-dark` or `themes/<name>-light` and change the colours.

## How it works

These are plain configuration files, linked into the home folder with
[GNU Stow](https://www.gnu.org/software/stow/). Editing a file here changes the
running configuration. No configuration file is generated.

| Path | Holds | Linked to |
| --- | --- | --- |
| [`bin/`](bin/README.md) | Shared commands, by group | `~/.local/bin` |
| [`config/`](config/README.md) | One package per application | `~/.config`, `~` |
| [`data/`](data/README.md) | Desktop entries, icons, wallpapers | `~/.local/share` |
| `themes/` | One folder of colour files per theme | Through one link |
| [`hosts/`](hosts/README.md) | Exceptions for one device, optional | `~` |
| `profiles/` | Which packages this machine links | Not linked |
| [`docs/`](docs/README.md) | All keys, and the pictures on this page | Not linked |

Everything here belongs to one user and needs no root.

## The Ansible project

[linux-environment-iac](https://github.com/alexandrelamberty/linux-environment-iac)
sets up the whole machine. It installs the programs and the font, clones this
repository, writes `profiles/profile` from its inventory, places the private
files in `~/.config/secrets` and runs `install.sh`.

The dotfiles also work without it. [Private
files](config/README.md#private-files) lists what the public files read from
`~/.config/secrets`.

## Install a machine

The Ansible project does this. By hand, first install the font
[Iosevka Nerd Font Mono](https://github.com/ryanoasis/nerd-fonts/releases), then:

```bash
git clone https://github.com/alexandrelamberty/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
cp profiles/example profiles/profile   # keep the packages you want
./install.sh --dry-run
./install.sh
```

If existing files are in the way, the installer names them and changes nothing.
`--backup DIR` moves them aside first.

A package mirrors the home folder, so `config/i3/.config/i3/config` becomes
`~/.config/i3/config`. To link one package, run `stow --dir=config i3` here. To
remove its links, add `--delete`.

`install.sh` also turns on a check of every commit for private data. It needs
[gitleaks](https://github.com/gitleaks/gitleaks).

## Common changes

- **Add an application:** create `config/<name>` with its files, and add it to the
  profile.
- **Add a web page to the menu:** add a line to `config/rofi/.config/rofi/links`,
  or to `~/.config/secrets/rofi-links` if it is private.
- **Add a system command to the menu:** add a line to
  `config/rofi/.config/rofi/system`.
- **Change a key:** give it a description, as the others in that file have, and run
  `docs/draw keys`.
- **Add a device:** add it to the Ansible inventory. Use `hosts/` only if
  something must differ.

The history of the former separate repositories is included. Use
`git log --follow -- <file>` to go past the move to this layout.

## Licence

[MIT](LICENSE), with two exceptions: the Ranger plugin `ranger_devicons` keeps
[its own licence](config/ranger/.config/ranger/plugins/ranger_devicons/LICENSE),
and the logos in `data/icons` belong to their owners.
