# .profile was soured
export PROFILE_SOURCED=true

# Checking that variables are set...
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

mkdir -p "${XDG_CONFIG_HOME}"
mkdir -p "${XDG_DATA_HOME}"
mkdir -p "${XDG_CACHE_HOME}"
mkdir -p "${XDG_STATE_HOME}"

# Shell settings
export TERM="xterm-256color"    # getting proper colors
export HISTSIZE=1000
export SAVEHIST=1000
export HISTCONTROL=ignoredups:erasedups
export HISTFILE="${XDG_STATE_HOME}/shell_history"

# Adding flatpak to the path's variable.
export PATH="$HOME/.local/share/flatpak/exports/bin:$PATH"
export PATH="/var/lib/flatpak/exports/bin:$PATH"

# Configurations for default programs.
export EDITOR="nvim"
#export XDG_CURRENT_DESKTOP=thunar
export MANPAGER='nvim +Man!'
#export BROWSER=firefox

# Misc
export LANG=en_US.UTF-8 
export LC_ALL=en_US.UTF-8
export XDG_SESSION_TYPE=wayland
export MOZ_ENABLE_WAYLAND=1

# Program configs
export DOCKER_CONFIG="$HOME/.config/docker"

# 
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx

platform=$(uname)

# Not all of my machines are AMD
if [ "Linux" = "$platform"  ] && grep -q "AMD" /proc/cpuinfo; then
    export AMD_DEBUG="nongg,nodma"
fi

# Starting the window manager...
if [ -n "$SSH_TTY" ]; then
    if [ "Linux" = "$platform" ]; then
        export TERM=linux
    fi
else
    # exec start-hyprland
    if [ "Linux" = "$platform" ]; then
        if [ "$(tty 2>/dev/null)" = "/dev/tty1" ]; then
            exec sway
        fi
    else
        if [ "$(tty 2>/dev/null)" = "/dev/ttyv0" ]; then
            exec startx
        fi
    fi
fi
