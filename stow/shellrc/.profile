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
    current_tty="$(tty 2>/dev/null)"
    wm_hook="${XDG_CONFIG_HOME}/local/wm.sh"

    case "$current_tty" in
        "/dev/tty1"|"/dev/ttyv0")
            if [ -x "$wm_hook" ]; then
                exec "$wm_hook"
            else
                case "$platform" in
                    Linux)
                        export XDG_SESSION_TYPE=wayland
                        export MOZ_ENABLE_WAYLAND=1

                        exec sway
                        ;;
                    FreeBSD|OpenBSD|NetBSD) # X11 / BSD defaults
                        exec startx
                        ;;
                    SunOS) # OpenIndiana / illumos (X11)
                        exec startx
                        ;;
                esac 
            fi
        ;;
    esac
fi
