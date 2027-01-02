#!/bin/sh

export XDG_SESSION_TYPE=wayland
export MOZ_ENABLE_WAYLAND=1

exec start-hyprland
