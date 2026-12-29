# Neovim

## Parent project

This directory is the Neovim package of the parent
[dotfiles project](../../README.md). It provides the Lua editor configuration,
plugin specification, language tooling, debugging setup, and shared theme
controls. Stow links `.config/nvim` to `~/.config/nvim`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) installs this package.
- Neovim 0.12 or newer is required, for its Treesitter and language server
  support. Debian 13 has 0.10, which is too old. Git is required too.
- The first start needs a network: lazy.nvim installs itself and the plugins.
- Ranger and `python3-pynvim` are required for Ranger inside Neovim.
- Mason manages the configured language servers and external tools.

## Install

Add `config/nvim` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config nvim
```

## Structure

- `init.lua` loads configuration modules independently, so one optional
  failure does not stop the rest of startup.
- `lua/eevos/plugins.lua` lists the plugins, for lazy.nvim.
- `lazy-lock.json` holds the exact version of each plugin.
- `lua/eevos/plugins/` holds plugin-specific setup.
- `lua/eevos/lsp/` and `lua/eevos/dap/` configure language servers and
  debugging adapters.
- The `theme` command chooses the colours; `:ThemeReload` loads them again.

## Files

| Key | Opens |
| --- | --- |
| Space `e` | The tree view on the right; again to close it |
| `-` | Ranger, in a window over the current file |

In Ranger, Enter opens a file here, Ctrl-T in a tab, Ctrl-X below and Ctrl-V beside.
It shows no pictures inside Neovim.

A folder, such as `nvim .`, opens in the tree view. In the tree, `g?` lists all keys:
Enter opens a file, Ctrl-V beside the current one, `a` creates, `r` renames, `d`
deletes, and `I` shows the files that Git ignores.

## Integrations

The parent `bin` package coordinates shared themes with i3, Polybar, Rofi, and
Tmux.

## Plugins

| Command | Does |
| --- | --- |
| `:Lazy` | Shows the plugins and their state |
| `:Lazy update` | Moves the plugins to newer versions |
| `:Lazy restore` | Goes back to the versions in `lazy-lock.json` |

An update writes the new versions to `lazy-lock.json`. That file is a link into this
repository, so it shows up as a change here. Commit it when Neovim works well, and
the other machines get the same versions with `:Lazy restore`.

## Validate

```bash
nvim --headless '+qall'
```

Inside Neovim, use `:Lazy`, `:Mason`, and `:checkhealth`.
