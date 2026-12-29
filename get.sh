#!/bin/bash
# Install or update yt-dlp-otify in Termux.
#   First install: bash -c "$(curl -fsSL https://raw.githubusercontent.com/kfkelvinng/yt-dlp-otify/main/get.sh)"
#   Update:        source ~/yt-dlp-otify/get.sh
# Downloads the latest scripts from main to ~/yt-dlp-otify, runs setup.sh if
# yt-dlp, ffmpeg or storage access is missing, then install.sh (adds
# ytdlp720.sh to ~/.bash_profile once and loads it).

_ytdlp_otify_get() {
local base="${YTDLP_OTIFY_BASE:-https://raw.githubusercontent.com/kfkelvinng/yt-dlp-otify/main}"
local dir="$HOME/yt-dlp-otify"
local here="$PWD" f

mkdir -p "$dir" && cd "$dir" || return 1
for f in get.sh setup.sh install.sh ytdlp720.sh; do
if ! curl -fsSL -o "$f.tmp" "$base/$f"; then
echo "Failed to download $f" >&2
rm -f "$f.tmp"; cd "$here"; return 1
fi
mv "$f.tmp" "$f"
done

# setup.sh (storage access, pkg upgrade, pip install) is only needed once.
# Run it again only if something it sets up is missing, or if asked to.
if [ -n "$YTDLP_OTIFY_SETUP" ] || [ ! -d "$HOME/storage" ] \
|| ! command -v yt-dlp >/dev/null || ! command -v ffmpeg >/dev/null; then
source setup.sh
else
echo "Skipping setup.sh (already set up; run with YTDLP_OTIFY_SETUP=1 to force)."
fi
source install.sh
cd "$here"
}

if _ytdlp_otify_get; then
if [ -n "${BASH_SOURCE[0]}" ] && [ "${BASH_SOURCE[0]}" != "$0" ]; then
echo "Done. yt, ytdmo and cdd are ready in this shell."
else
echo "Done. Open a new Termux session (or run: source ~/.bash_profile) to use yt, ytdmo and cdd."
fi
fi
unset -f _ytdlp_otify_get
