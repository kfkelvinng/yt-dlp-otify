#!/bin/bash
# Make the ytdlp720.sh functions available in every new Termux shell.
# Adds one "source" line to ~/.bash_profile; safe to run more than once.

script="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/ytdlp720.sh"
line="source \"$script\""
profile="$HOME/.bash_profile"

if [ -f "$profile" ] && grep -qxF "$line" "$profile"; then
echo "Already installed in $profile"
else
echo "$line" >> "$profile"
echo "Added to $profile"
fi

source "$script"
