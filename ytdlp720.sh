#!/bin/bash
# Helper functions for yt-dlp on Termux.
# Load them with: source ytdlp720.sh  (install.sh adds this to ~/.bash_profile)

# Output name: title cut to 32 characters, then the video id, which is never cut.
# (--trim-filenames trims the whole name, so it could drop the id.)
YTDLP_OTIFY_NAME='%(title).32s [%(id)s].%(ext)s'

# Your own playlist commands, made with ytd_add. Kept outside the scripts
# folder so updating never overwrites them.
YTDLP_OTIFY_PLAYLISTS="${XDG_CONFIG_HOME:-$HOME/.config}/yt-dlp-otify/playlists.sh"

function cdd() {
cd /storage/emulated/0/Download
}

# Download video(s) at up to 720p. Quote URLs that contain &: yt 'https://...'
function yt(){
yt-dlp -S res:720 -o "$YTDLP_OTIFY_NAME" --download-archive da.txt "$@"
}

# Download a playlist into a folder, skipping videos already downloaded there.
#   ytpl audio|video <folder> '<playlist url>'
# audio extracts audio only (yt-dlp -x); video downloads at up to 720p.
function ytpl(){
if [ $# -ne 3 ] || { [ "$1" != audio ] && [ "$1" != video ]; }; then
echo "Usage: ytpl audio|video <folder> '<playlist url>'" >&2
return 1
fi
local mode="$1" dir="$2" url="$3"
mkdir -p "$dir" && cd "$dir" || return
# Older versions used da.tx by mistake; keep that history so nothing re-downloads.
if [ -f da.tx ] && [ ! -f da.txt ]; then
mv da.tx da.txt
fi
if [ "$mode" = audio ]; then
yt-dlp -o "$YTDLP_OTIFY_NAME" --download-archive da.txt -x "$url"
else
yt-dlp -S res:720 -o "$YTDLP_OTIFY_NAME" --download-archive da.txt "$url"
fi
}

# Save a playlist as its own command, e.g.
#   ytd_add ytd_my_rock audio /storage/emulated/0/Music/rock 'https://www.youtube.com/playlist?list=...'
# then run: ytd_my_rock
# Running it again with the same name replaces that command.
function ytd_add(){
if [ $# -ne 4 ]; then
echo "Usage: ytd_add <name> audio|video <folder> '<playlist url>'" >&2
return 1
fi
local name="$1" mode="$2" dir="$3" url="$4" file="$YTDLP_OTIFY_PLAYLISTS"
if ! [[ "$name" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
echo "Name must be letters, digits and _ (not starting with a digit): $name" >&2
return 1
fi
if [ "$mode" != audio ] && [ "$mode" != video ]; then
echo "Mode must be audio or video: $mode" >&2
return 1
fi
if type "$name" >/dev/null 2>&1 && ! grep -q "^$name()" "$file" 2>/dev/null; then
echo "$name is already a command; pick another name." >&2
return 1
fi
mkdir -p "$(dirname "$file")" || return
local line
line="$name() { ytpl $(printf '%q %q %q' "$mode" "$dir" "$url"); }"
{ grep -v "^$name()" "$file" 2>/dev/null; echo "$line"; } > "$file.tmp" && mv "$file.tmp" "$file" || return
eval "$line"
echo "Saved $name to $file"
}

# Sample playlist: audio into the otaku folder.
function ytdmo(){
ytpl audio /storage/emulated/0/Music/otaku 'https://www.youtube.com/playlist?list=PLGq1OdqDZtGY'
}

if [ -f "$YTDLP_OTIFY_PLAYLISTS" ]; then
source "$YTDLP_OTIFY_PLAYLISTS"
fi
