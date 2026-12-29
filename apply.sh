#!/bin/bash
set -eo pipefail

SPATH="$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)"
DOTFILES="${SPATH}/stow/"

stow -d "${DOTFILES}" -t "${HOME}" $(find "$DOTFILES" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -exec basename {} \;) 
