#!/usr/bin/env python3
"""Run the commands a walkthrough page shows, and compare what they print.

A `<pre>` under `.walk` is a console transcript: a line that starts with `$ `
is a command, and the lines below it are its output. `...` stands for any
text, as in doctest, which keeps ids, dates and paths off the page. The
commands of one page run in order, in one shell, on a terminal, and with an
empty home directory.

    python3 scripts/run_walkthrough.py docs/start/index.html docs/sit/index.html

The first step of a page installs the published programs, so run this on a
machine made for it. The site workflow does.
"""

from __future__ import annotations

import doctest
import os
import pty
import re
import shlex
import sys
import tempfile
from html.parser import HTMLParser
from pathlib import Path
from typing import NamedTuple

ROOT = Path(__file__).resolve().parents[1]

# Set between a prompt, the output of its command and the exit status. No
# program prints it, and a terminal shows nothing for it.
MARK = "\x1e"
# The installer starts a writer at the default port. A page that starts one of
# its own stops it as its last step.
CLEAN_UP = "env -u PACKSET_HOME -u PACKSET_PORT packset stop\n"


class Step(NamedTuple):
    command: str
    shown: str


class Transcripts(HTMLParser):
    """The text of each `<pre>` under `.walk`."""

    def __init__(self) -> None:
        super().__init__()
        self.blocks: list[str] = []
        self._walk = False
        self._pre = False

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        self._walk |= "walk" in (dict(attrs).get("class") or "").split()
        if tag == "pre" and self._walk:
            self._pre = True
            self.blocks.append("")

    def handle_endtag(self, tag: str) -> None:
        self._pre &= tag != "pre"

    def handle_data(self, data: str) -> None:
        if self._pre:
            self.blocks[-1] += data


def steps(page: str) -> list[Step]:
    """Each command of the page, with the output shown below it."""
    transcripts = Transcripts()
    transcripts.feed(page)
    return [
        Step(command, shown)
        for block in transcripts.blocks
        for command, shown in re.findall(
            r"^\$ (.*)\n?((?:(?!\$ ).*\n?)*)", block, flags=re.MULTILINE
        )
    ]


def run(commands: list[str], home: Path) -> list[tuple[str, int]]:
    """What each command prints and its exit status, from one shell."""
    script = home / "walkthrough.sh"
    script.write_text(
        "stty -echo cols 160\ncd\n"
        + "".join(
            f"printf '{MARK}$ %s\\n{MARK}' {shlex.quote(command)}\n"
            f"{command}\n"
            f"printf '{MARK}%d\\n' $?\n"
            for command in commands
        )
        + f"printf '{MARK}'\n{CLEAN_UP}"
    )
    environment = {
        "HOME": str(home),
        "PATH": os.environ["PATH"],
        "LANG": "C.UTF-8",
        "TERM": "dumb",
    }
    printed = bytearray()

    def read(terminal: int) -> bytes:
        data = os.read(terminal, 4096)
        printed.extend(data)
        return data

    pty.spawn(
        ["env", "-i", *(f"{k}={v}" for k, v in environment.items()), "bash", str(script)],
        read,
    )
    text = printed.decode(errors="replace").replace("\r\n", "\n")
    _, *parts = text.split(MARK)
    return [(out, int(status)) for out, status in zip(parts[1::3], parts[2::3])]


def differences(page: Path) -> list[str]:
    """Where the page and its commands disagree."""
    shown = steps(page.read_text())
    if not shown:
        return [f"{page}: no command under .walk"]
    # Beside the checkout: ljos takes a home under /tmp for a test, and it does
    # not put a tracker inside somebody's repository.
    with tempfile.TemporaryDirectory(prefix="walkthrough-", dir=ROOT.parent) as home:
        printed = run([step.command for step in shown], Path(home))
    matches = doctest.OutputChecker().check_output
    found = [
        f"{page}: $ {step.command}\n--- the page\n{step.shown}--- the command, exit {status}\n{out}"
        for step, (out, status) in zip(shown, printed)
        if status or not matches(step.shown.rstrip("\n"), out.rstrip("\n"), doctest.ELLIPSIS)
    ]
    if len(printed) < len(shown):
        found.append(f"{page}: the shell ended at $ {shown[len(printed)].command}")
    return found


def main(pages: list[str]) -> int:
    found = [difference for page in pages for difference in differences(Path(page))]
    print("\n".join(["", *found]) if found else "\nEach page shows what its commands print.")
    return bool(found)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
