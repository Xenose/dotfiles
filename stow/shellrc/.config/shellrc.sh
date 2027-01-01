#!/bin/sh
# shellrc

if [ -z "$PROFILE_SOURCED" ]; then
    . "${HOME}/.profile"
fi

# loading custom scripts
# . "${HOME}/.scripts/tools/copy.sh"
# . "${HOME}/.scripts/tools/update.sh"

### ALIASES ###
# navigation
case "$(uname)" in
    Darwin)	alias ls='ls -G' ;;
    Linux)	alias ls='ls --group-directories-first --color' ;;
esac

alias ls='ls --color'
alias ll='ls -l'
alias la='ls -a'
alias lla='ls -la'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias cls='clear'
alias hyprland='Hyprland'

alias copy='python3 ${HOME}/.local/scripts/copy/src/main.py'


# End of lines configured by zsh-newuser-install
case $- in
    *i*)
        clear
        
        if command -v fastfetch > /dev/null; then
            fastfetch
        elif command -v neofetch > /dev/null; then
            neofetch
        fi

        ;;
esac
