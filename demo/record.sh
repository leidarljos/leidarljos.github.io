#!/usr/bin/env bash
# Record the two casts the landing page plays, each on a fresh seat.
#
#     demo/record.sh
#
# ASCIINEMA is the command that runs asciinema 2.4.0. DEMO_BIN names a
# directory with the programs when the ones on PATH are not the ones to show.
# A cast that shows this login, this host or this home directory is an error.
set -euo pipefail
cd "$(dirname "$0")/.."
read -ra asciinema <<< "${ASCIINEMA:-asciinema}"

record() {
  local cast=$1 cols=$2 rows=$3
  "${asciinema[@]}" rec --quiet --overwrite --idle-time-limit 6 \
    --cols "$cols" --rows "$rows" --command 'demo/setup.sh demo/demo.sh' "$cast"
  if { head -n 1 "$cast"; "${asciinema[@]}" cat "$cast"; } |
    grep -F -e "$(id -un)" -e "$(uname -n)" -e "$HOME"; then
    echo "$cast shows this machine" >&2
    exit 1
  fi
}

record demo/ljos-demo.cast 120 24
record demo/ljos-demo-narrow.cast 52 30
