#!/usr/bin/env bash
set -euo pipefail

# Run bash scripts/link-skills.sh to use this checkout's live skill files.
# Existing entries, including dangling symlinks, are left alone.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../skills"
shopt -s nullglob
install_dir="$HOME/.agents/skills"
mkdir -p -- "$install_dir"

for directory in */; do
  skill=${directory%/}
  dest="$install_dir/$skill"
  if [[ ! -e $dest && ! -L $dest ]]; then
    ln -s -- "$PWD/$skill" "$dest"
  fi
done
