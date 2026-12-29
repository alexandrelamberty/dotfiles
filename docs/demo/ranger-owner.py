"""Ranger plugin for the demo: do not show who draws the pictures."""

from ranger.gui.widgets.statusbar import StatusBar

StatusBar._get_owner = lambda self, target: "demo"
StatusBar._get_group = lambda self, target: "demo"
