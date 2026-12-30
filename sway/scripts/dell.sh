#!/usr/bin/env bash
# usage: dell.sh off|on

case $1 in
    off)
        timeout 3 ddcutil setvcp d6 4 --noverify
        swaymsg "output HDMI-A-1 power off"
        ;;
    on)
        swaymsg "output HDMI-A-1 power on"
        timeout 3 ddcutil setvcp d6 1 --noverify
        ;;
esac
