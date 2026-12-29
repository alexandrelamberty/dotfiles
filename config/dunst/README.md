# Dunst configuration

Notification system.

## Behavior

- Notifications follow the mouse monitor and appear in the top-right corner.
- Low, normal, and critical urgency colors are managed by the shared
  `theme` command.
- Volume and brightness notifications stack, time out quickly, and are skipped
  by the sound hook.
- Critical notifications stay visible until dismissed and still appear over
  fullscreen windows.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

Optional sound playback uses the first available backend from
`canberra-gtk-play`, `paplay`, `pw-play`, or `play`.

## Sound

`scripts/notification-handler` logs notifications to
`$XDG_STATE_HOME/dunst/notifications.log` and calls
`scripts/notification-sound` for normal and critical urgency.

Set `DUNST_SOUND=0` to mute notification sounds. Set
`DUNST_SOUND_MIN_INTERVAL` to change the minimum number of seconds between
sounds. Custom sounds can be placed at:

- `$XDG_DATA_HOME/sounds/eevos/notification.oga`
- `$XDG_DATA_HOME/sounds/eevos/critical.oga`

## Battery

`scripts/battery-low-monitor` watches `/sys/class/power_supply` and sends
actionable dunst notifications with `dunstify`.

Defaults:

- low warning: `20%`
- critical warning: `10%`
- recovery threshold: `25%`
- check interval: `60` seconds
- snooze action: `600` seconds

The monitor is started from i3 with
`~/.config/dunst/scripts/battery-low-monitor`. It only alerts while the battery
is discharging, stores state in `$XDG_STATE_HOME/dunst`, and uses the
`battery-low` dunst stack tag so newer battery alerts replace older ones.
Actions are available from dunst's context menu. In this config, right-click a
notification to open the rofi action menu because `dunstrc` sets
`dmenu = /usr/bin/rofi -dmenu -p dunst`; left-click triggers the default
action.

Useful probes:

```sh
~/.config/dunst/scripts/battery-low-monitor --once
dunstify -u normal -i battery-low -A power,"Power menu" -A snooze,Snooze -A dismiss,Dismiss -b "Battery low" "Action test"
```

## Testing

Run the bundled smoke test after changing the config or restarting dunst:

```sh
~/.config/dunst/scripts/notification-test
```

The test sends:

- low, normal, and critical urgency notifications
- an icon/image notification using `notify-send -i` and `image-path`
- a handler notification that should appear in the dunst hook log
- an action notification with three buttons

Handler output is written to
`$XDG_STATE_HOME/dunst/notifications.log`; action clicks are written to
`$XDG_STATE_HOME/dunst/actions.log`.

Useful manual probes:

```sh
notify-send -u low "Dunst low" "Low urgency test"
notify-send -u normal "Dunst normal" "Normal urgency test"
notify-send -u critical "Dunst critical" "Critical should stay visible"
notify-send -u normal -i dialog-information "Dunst icon" "Icon lookup test"
notify-send -A default="Default" -A later="Later" "Dunst action" "Choose an action"
```

If actions do not log, keep the action notification open long enough to click a
button. If colors look like defaults, restart the running daemon with
`systemctl --user restart dunst.service` and confirm `dunstctl rules --json`
lists the configured rules.

## References

- <https://dunst-project.org/documentation/>
