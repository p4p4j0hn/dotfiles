#!/bin/sh
# Bootstrap a fresh Ubuntu install to the point where the dotfiles
# playbook can run: git and python3-venv from apt, just from snap,
# then clone and apply.
set -eu

REPO="https://github.com/p4p4j0hn/dotfiles.git"
DEST="$HOME/src/dotfiles"

sudo apt-get update
sudo apt-get install -y git curl python3-venv
sudo snap install --classic just

mkdir -p "$HOME/src"
if [ -d "$DEST/.git" ]; then
    git -C "$DEST" pull --ff-only
else
    git clone "$REPO" "$DEST"
fi

cd "$DEST"
just setup
just apply
