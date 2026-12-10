#!/usr/bin/env bash
# Run this on a fresh machine after cloning the repo.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
command -v stow >/dev/null || sudo pacman -S --needed stow
for pkg in config home; do
  if [[ -d "$pkg" ]]; then
    stow --target="$HOME" --restow "$pkg"
  fi
done
echo "Dotfiles linked."
echo "If stow reported conflicts, move or delete the default file it names and run this again."
