#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$HOME/Media/screenie"
filepath="$HOME/Media/screenie/$(date +%s).png"

case "${1:-fullscreen}" in
  region)
    wayfreeze & PID=$!; sleep .1
    grim -g "$(slurp -b '#2E2A1E55' -c '#228b22ff')" - | wl-copy
    kill $PID
    ;;
  region-save)
    # grim - | imv - -f -u nearest_neighbour
    wayfreeze & PID=$!; sleep .1
    grim -g "$(slurp -b '#2E2A1E55' -c '#228b22ff')" "$filepath"
    kill $PID
    ;;
  annotate)
    grim - | satty -f - --fullscreen --output-filename "$filepath" --early-exit
    ;;
  *)
    grim "$filepath"
    ;;
esac
