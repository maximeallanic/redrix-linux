#!/usr/bin/env bash
# Records the checklist installer's read-only commands. $1: the checkout. Home paths are shortened to ~ on screen.
REPO=$1
type_cmd() { printf '\033[1;32m$\033[0m '; for ((i = 0; i < ${#1}; i++)); do printf '%s' "${1:i:1}"; sleep 0.04; done; echo; sleep 0.4; }
show() { sed -u -e 's/\x1b\[[0-9;]*m//g' -e "s|$REPO/components/[a-z-]*/|<kit>/|g" -e "s|$REPO|~/redrix-linux|g" -e "s|$HOME|~|g" | cut -c1-"$1" | while IFS= read -r l; do printf '%s\n' "$l"; sleep 0.09; done; }
cd "$REPO"
type_cmd './install.sh --list'
./install.sh --list 2>&1 | cut -c1-49 | show 100
sleep 2.5
echo
type_cmd './install.sh --dry-run haptics'
./install.sh --dry-run haptics 2>&1 | head -17 | show 110
sleep 3
