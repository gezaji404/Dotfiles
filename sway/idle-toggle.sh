#!/bin/bash
saved="$XDG_RUNTIME_DIR/swayidle.args"

if pid=$(pgrep -xo swayidle); then
    cat "/proc/$pid/cmdline" > "$saved"
    kill "$pid"
    notify-send "Idle lock OFF"
elif [[ -s $saved ]]; then
    mapfile -d '' cmd < "$saved"
    setsid -f "${cmd[@]}"
    notify-send "Idle lock ON"
else
    notify-send "swayidle isn't running"
fi
