#!/usr/bin/env bash
# DAEMONS onto a DAEMICOM, over SSH from this computer (BUILD.md). The program is daemons-companion's, shared by every
# Raspberry Pi board, so this fetches that repository beside this one if it is missing and runs its installer.
#   ./setup.sh <user>@<the Pi's name>          build and install
#   ./setup.sh <user>@<the Pi's name> probe    only read what the Pi has, changing nothing on it
#   COMPANION_ROOT=/path ./setup.sh ...        a daemons-companion kept somewhere else
set -euo pipefail
host="${1:-}"
[[ "$host" == ?*@?* && ( $# == 1 || ( $# == 2 && "$2" == probe ) ) ]] || { echo "usage: ./setup.sh <user>@<the Pi's name> [probe]" >&2; exit 64; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
companion="${COMPANION_ROOT:-$here/../daemons-companion}"
if [[ ! -d "$companion" ]]; then
  echo "fetching daemons-companion into $companion"
  git clone --quiet https://github.com/CodeMusic/daemons-companion.git "$companion"
fi
install="$companion/firmware/pizero/tools/install.sh"
[[ -x "$install" ]] || { echo "setup: no installer at $install" >&2; exit 1; }
BOARD=daemicom exec "$install" "$@"
