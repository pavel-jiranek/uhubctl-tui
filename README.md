# uhubctl-tui

A full-screen Bash terminal UI for [`uhubctl`](https://github.com/mvp/uhubctl).
It lists smart USB hub ports and lets you power them on, off, or cycle them without typing hub locations and port numbers.

## Dependencies

- Bash
- `uhubctl`
- `sudo` (the UI re-launches itself as root when needed)
- `tput` and `stty` (ncurses / terminal tools)
- Standard coreutils (`cat`, `sed`, `tr`, `readlink`)

## Install

```bash
./install.sh
```

This copies `uhubctl-tui` to `/usr/local/bin/uhubctl-tui`. Override the prefix with `PREFIX=/some/path ./install.sh`.

## Run

```bash
uhubctl-tui
```

If you are not root, the script re-executes itself with `sudo`.
USB hub control usually needs root unless udev rules grant access.

By default the list refreshes every 5 seconds. `--interval SECONDS` changes that period.
`--interval 0` turns auto-refresh off; `r` refreshes manually.

## Keys

| Key | Action |
| --- | --- |
| Up / Down or `k` / `j` | Select a hub row or a port row |
| `o` | Power on the selected port, or the whole hub on a hub row |
| `f` | Power off the selected port, or the whole hub on a hub row |
| `c` | Cycle power on the selected port, or the whole hub on a hub row |
| `r` | Refresh the port list |
| `q` | Quit |

Hub rows use `*` in the PORT column and `all ports` in the DEVICE column. POWER is `on`, `off`, or `mix`.

Power actions run immediately. Cycling uses `uhubctl`'s default 2 second delay.

USB 2 and USB 3 companion hubs are listed as separate hubs, matching default `uhubctl` output.
