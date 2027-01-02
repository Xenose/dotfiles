#!/bin/sh
set -eu

HOST=""
SPATH="$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)"
DOTFILES="${SPATH}/stow/"

if ! command -v stow >/dev/null 2>&1; then
    printf 'Error: stow is not installed or not in PATH\n' >&2
    exit 1
fi

while getopts "h:" opt; do
    case "$opt" in
        h)
            HOST="${SPATH}/$OPTARG"
            ;;
        *)
            printf 'Usage: %s [-h HOST]\n' "$0" >&2
            exit 2
            ;;
    esac
done

if [ -d "$HOST" ]; then
    echo "Host found [ $HOST ]"
    stow -d "${HOST}" -t "${HOME}" $(find "${HOST}" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -exec basename {} \;) 
fi

stow -d "${DOTFILES}" -t "${HOME}" $(find "${DOTFILES}" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -exec basename {} \;)
