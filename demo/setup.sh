#!/usr/bin/env bash
# Run a command on a fresh seat.
#
#     demo/setup.sh demo/demo.sh
#
# The seat has a home, a tracker, a deed store and a memory server of its own,
# all in one new directory, ~/ljos-demo-XXXXXX, so no memory, ticket or deed of
# yours is read or written. The server stops with the command. The directory
# stays until you delete it. DEMO_BIN names a directory with the programs when
# the ones on PATH are not the ones to show.
set -euo pipefail

seat=$(mktemp -d "$HOME/ljos-demo-XXXXXX")
mkdir -p "$seat"/{home,tracker/Software,deeds,claims,pack}
mkdir -m 700 "$seat/run"
git -C "$seat/tracker" init -q
git -C "$seat/tracker" config user.name ada
git -C "$seat/tracker" config user.email ada@example.org

export PATH="${DEMO_BIN:+$DEMO_BIN:}$PATH"
export PACKSET_PORT=18797 PACKSET_HOME="$seat/pack"
export PACKSET_EMBED_CACHE="${PACKSET_EMBED_CACHE:-$HOME/.cache/packset/embed}"
packsetd --port "$PACKSET_PORT" --home "$PACKSET_HOME" > "$seat/packsetd.log" 2>&1 &
server=$!
trap 'kill "$server"' EXIT
tries=0
until packset status > /dev/null 2>&1; do
  ((++tries < 100)) || { cat "$seat/packsetd.log" >&2; exit 1; }
  sleep 0.2
done

# The prompt hook answers in its own process, so it leaves no helper running.
env -i HOME="$seat/home" PATH="$PATH" TERM=xterm-256color LANG=C.UTF-8 TZ=UTC \
  XDG_RUNTIME_DIR="$seat/run" LJOS_HOOKD=off LJOS_SEAT=ada \
  VISSUE_ROOT="$seat/tracker" DEEDAR_URL="file://$seat/deeds" CLAIMDAG_DIR="$seat/claims" \
  PACKSET_HOME="$PACKSET_HOME" PACKSET_PORT="$PACKSET_PORT" PACKSET_EMBED_CACHE="$PACKSET_EMBED_CACHE" "$@"
