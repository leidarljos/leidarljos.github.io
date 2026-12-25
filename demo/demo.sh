#!/usr/bin/env bash
# One ticket on a fresh seat, one screen per idea. This script types the
# commands. What they print is what ljos prints.
#
#     demo/setup.sh demo/demo.sh
set -u

# Type a command at a prompt, run it, and leave its output up for a while.
run() {
  local command=$1 i
  printf '\033[33m$\033[0m '
  for ((i = 0; i < ${#command}; i++)); do
    printf '%s' "${command:i:1}"
    sleep 0.03
  done
  sleep 0.4
  printf '\n'
  eval "$command"
  sleep "$2"
}

# Clear the screen and say what it shows.
screen() {
  clear
  printf '\033[2m# %s\033[0m\n' "$1"
  sleep 1.2
}

screen "An agent keeps what it learned."
run 'ljos remember "The release build needs --locked. Without it the lockfile drifts."' 6

screen "A hook answers each prompt with what bears on it."
run 'echo "How do I cut the release build?" | ljos hook --prompt --text 2> /dev/null' 5

screen "The command check names the risk and lets the command run."
run 'ljos policy -- git push --force origin main' 5

screen "Work is a ticket, and one seat holds it."
run 'id=$(ljos file "Cut the release build" -p demo 2> /dev/null)' 0.5
run 'ljos sitting $id' 5
run 'LJOS_SEAT=grace ljos claim $id' 6

screen "Finish stores the lesson at once, marked as an agent's."
run 'ljos finish $id --lesson "Tag after the build passes. A tag set earlier had to move."' 4
run 'ljos search "release build"' 6
