#!/usr/bin/env bash
# The four books and their covers here are copies. The game and the companion are built from the originals, so change a
# book in DAEMONS (docs/), then run this. The covers are the companion's (server/data/art/books/).
#   ./sync.sh           say what differs, and fail if anything does
#   ./sync.sh --write   copy them
set -euo pipefail
case "${1:-}" in ""|--write) ;; *) echo "usage: ./sync.sh [--write]" >&2; exit 64 ;; esac
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
daemons="${DAEMONS_ROOT:-$here/../DAEMONS}" companion="${COMPANION_ROOT:-$here/../daemons-companion}"
behind=0
same() { # original  copy
  [[ -f "$1" ]] || { echo "sync: no $1" >&2; exit 1; }
  cmp -s "$1" "$here/$2" && return
  if [[ "${write:-}" ]]; then cp "$1" "$here/$2"; echo "copied $2"; else echo "behind: $2"; behind=1; fi
}
[[ "${1:-}" == --write ]] && write=1
for b in lore-of-the-daemicom daemicom-user-manual book-of-familiars book-of-talismans; do same "$daemons/docs/$b.md" "books/$b.md"; done
for c in lore daemicom familiars talismans; do same "$companion/server/data/art/books/$c.png" "books/covers/$c.png"; done
(( behind )) && exit 1
echo "the books are the same as DAEMONS'"
