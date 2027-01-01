#!/bin/sh

action="$1"
value="${2:-5}"
distro="$(uname -s)"

case "${distro}" in
    "Linux")
        if command -v brightnessctl >/dev/null 2>&1; then
            case "$action" in
                up)   brightnessctl -n 5 set "${value}%+" ;;
                down) brightnessctl -n 5 set "${value}%-" ;;
            esac
        fi
        ;;
    "FreeBSD")
        if command -v backlight >/dev/null 2>&1; then
            case "$action" in
                up)   backlight incr "$value" ;;
                down) backlight decr "$value" ;;
            esac
        fi
        ;;
esac
