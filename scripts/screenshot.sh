#!/usr/bin/env bash

set -euo pipefail

directory="$HOME/Pictures/Screenshots"
filename="$(date +%Y-%m-%d_%H-%M-%S).png"

case "${1:-region}" in
    region)
        region=$(slurp) || exit 0

        grim -g "$region" - | wl-copy --type image/png

        notify-send "Screenshot captured" \
            "Region copied to clipboard."
        ;;

    full)
        grim - | wl-copy --type image/png

        notify-send "Screenshot captured" \
            "Entire desktop copied to clipboard."
        ;;

    save)
        region=$(slurp) || exit 0

        mkdir -p "$directory"
        grim -g "$region" "$directory/$filename"

        notify-send "Screenshot saved" "$filename"
        ;;

    *)
        echo "Usage: $0 {region|full|save}" >&2
        exit 1
        ;;
esac