#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
src="$root/uhubctl-tui"
prefix=${PREFIX:-/usr/local}
bindir="$prefix/bin"
dest="$bindir/uhubctl-tui"

die() {
  printf '%s\n' "$*" >&2
  exit 1
}

if [[ $# -gt 0 ]]; then
  die "Usage: PREFIX=/usr/local ./install.sh"
fi

[[ -f "$src" ]] || die "uhubctl-tui not found next to install.sh"
command -v uhubctl >/dev/null 2>&1 || die "uhubctl not found on PATH"

need_sudo=0
if [[ ! -d "$bindir" ]]; then
  parent=$prefix
  while [[ ! -d "$parent" && "$parent" != / ]]; do
    parent=$(dirname "$parent")
  done
  if [[ ! -w "$parent" ]]; then
    need_sudo=1
  fi
elif [[ ! -w "$bindir" ]]; then
  need_sudo=1
fi

run() {
  if [[ $need_sudo -eq 1 ]]; then
    command -v sudo >/dev/null 2>&1 || die "Need write access to $bindir (sudo not found)"
    sudo "$@"
  else
    "$@"
  fi
}

run mkdir -p "$bindir"
run install -m 755 "$src" "$dest"

printf 'Installed %s\n' "$dest"
