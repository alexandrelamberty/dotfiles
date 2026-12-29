# Desktop entries

## Requirements

This data package is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

The desktop session must include `~/.local/bin` in `PATH`; the tracked
`config/xprofile` package provides that for graphical sessions. Several entries
call portable launcher commands from the parent `bin` package instead of
embedding a user-specific home path.

## Create a new .desktop file, see ´foobar.desktop´

```conf
[Desktop Entry]
Name=Foobar
GenericName=Foo bar
GenericName[fr]=Foo bar
TryExec=foobar
Exec=foobar %F
Terminal=true
Type=Application
Keywords=Foo;bar;
Keywords[fr]=Foo;bar;
Icon=foobar
Categories=Utility;TextEditor;
StartupNotify=false
```

## Validate

```bash
desktop-file-validate <your desktop file>
```

## Install one entry manually

```bash
desktop-file-install --dir=$HOME/.local/share/applications ~/app.desktop
```

## Refresh the database

```bash
update-desktop-database ~/.local/share/applications
```

## Reference

- <https://wiki.archlinux.org/title/Desktop_entries>
- <https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#recognized-keys>
