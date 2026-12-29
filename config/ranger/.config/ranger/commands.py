"""Commands added to Ranger."""

import os
import subprocess

from ranger.api.commands import Command


class fzf_select(Command):
    """:fzf_select

    Find a file or folder below this one with FZF and go to it.
    """

    def execute(self):
        process = self.fm.execute_command(
            "fzf --preview 'fzf-preview {}'",
            universal_newlines=True, stdout=subprocess.PIPE)
        output, _ = process.communicate()
        if process.returncode == 0:
            path = os.path.abspath(output.rstrip("\n"))
            if os.path.isdir(path):
                self.fm.cd(path)
            else:
                self.fm.select_file(path)
