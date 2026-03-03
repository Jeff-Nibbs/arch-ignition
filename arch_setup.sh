#!/usr/bin/env bash
set -euo pipefail

# Show commansds as they run
set -x

# Check for pacman
if ! command -v pacman >/dev/null 2>&1; then
	echo "Pacman not found. Not saying you messed up but this aint going to work."
	exit 1
fi

# Validate sudo and keep hope alive
sudo -v 
while true; do
	sudo -n true
	sleep 60
	kill -0 "$$" || exit
done 2>/dev/null &

# Install my fav Arch packs
sudo pacman -Syu --noconfirm
sudo pacman -S --needed --noconfirm - < pkglist.txt

echo "It is done."
