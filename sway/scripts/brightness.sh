#!/usr/bin/env bash
case "$1" in
    up)   brightnessctl -q set 1%+ ;;
    down) brightnessctl -q -n1 set 1%- ;;
    *)    exit 1 ;;
esac

pct=$(brightnessctl -m | cut -d, -f4 | tr -d '%')

notify-send -t 1500 \
    -h string:x-canonical-private-synchronous:brightness \
    -h "int:value:$pct" \
    "Brightness ${pct}%"
