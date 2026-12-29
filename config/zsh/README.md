# Zsh

## Parent project

This directory is the Zsh package of the parent
[dotfiles project](../../README.md). It owns shell startup, prompt,
completions, key bindings, aliases, interactive environment settings, and
optional plugins. Stow links its root startup files into `$HOME` and the
modular configuration into `~/.config/zsh`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) installs this package.
- Zsh is required to load the configuration.
- Git is required only when explicitly bootstrapping the pinned optional
  plugins.

## Install

Add `config/zsh` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config zsh
```

## Structure

- `.zshenv` defines portable XDG and tool environment variables.
- `.zshrc` sets `ZDOTDIR`; `.config/zsh/.zshrc` loads the modules in order.
- `completion.zsh` assembles completion paths before one `compinit` run and
  stores its dump below `$XDG_CACHE_HOME/zsh`.
- `environment.zsh`, `aliases.zsh`, `prompt.zsh`, `keybindings.zsh`, and
  `vim-mode.zsh` keep interactive concerns separate.
- `environment.zsh` also loads `~/.config/secrets/environment.zsh` if it exists,
  for addresses and variables that are private.
- `utils.zsh` loads optional plugins from `~/.local/share/zsh/plugins` without network access.

## Integrations

The parent `bin` package supplies aliases and command-line helpers. The
separate `config/fzf` package is sourced after Zsh completion setup, providing
FZF widgets and previews. Plugins are intentionally installed outside shell
startup:

```bash
./bootstrap-plugins.sh
```

## Validate

```bash
env -u ZDOTDIR zsh -ic 'exit'
```

The command should complete without attempting network access. Start a new
terminal after changing interactive behavior.
