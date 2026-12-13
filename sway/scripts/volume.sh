#!/usr/bin/env bash
sink=@DEFAULT_SINK@
src=@DEFAULT_SOURCE@

notify() { notify-send -t 1500 -h "string:x-canonical-private-synchronous:$1" "${@:2}"; }
level()  { pactl get-sink-volume "$sink" | grep -oP '\d+(?=%)' | head -n1; }

case "$1" in
    up)
        pactl set-sink-mute "$sink" 0
        new=$(( $(level) + 1 ))
        pactl set-sink-volume "$sink" "$(( new > 100 ? 100 : new ))%" ;;
    down)
        pactl set-sink-volume "$sink" -1% ;;
    mute)
        pactl set-sink-mute "$sink" toggle ;;
    micmute)
        pactl set-source-mute "$src" toggle
        if pactl get-source-mute "$src" | grep -q yes; then
            notify mic "Mic muted"
        else
            notify mic "Mic on"
        fi
        exit 0 ;;
    *)  exit 1 ;;
esac

if pactl get-sink-mute "$sink" | grep -q yes; then
    notify volume "Volume muted"
else
    vol=$(level)
    notify volume -h "int:value:$vol" "Volume ${vol}%"
fi
