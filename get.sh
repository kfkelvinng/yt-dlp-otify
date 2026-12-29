#!/bin/bash
# One-line install for Termux:
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/kfkelvinng/yt-dlp-otify/main/get.sh)"
# Downloads the scripts to ~/yt-dlp-otify, sets up packages and installs the helpers.

base="${YTDLP_OTIFY_BASE:-https://raw.githubusercontent.com/kfkelvinng/yt-dlp-otify/main}"
dir="$HOME/yt-dlp-otify"

mkdir -p "$dir" && cd "$dir" || exit 1
for f in setup.sh install.sh ytdlp720.sh; do
curl -fsSLO "$base/$f" || { echo "Failed to download $f" >&2; exit 1; }
done

source setup.sh
source install.sh
echo "Done. Open a new Termux session (or run: source ~/.bash_profile) to use yt, ytdmo and cdd."
