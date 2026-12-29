#!/bin/bash
# Helper functions for yt-dlp on Termux.
# Load them with: source ytdlp720.sh  (install.sh adds this to ~/.bash_profile)

function cdd() {
cd /storage/emulated/0/Download
}

# Download video(s) at up to 720p. Quote URLs that contain &: yt 'https://...'
function yt(){
yt-dlp -S res:720 --trim-filenames 32 --download-archive da.txt "$@"
}

function ytdmo(){
cd /storage/emulated/0/Music/otaku || return
# Older versions used da.tx by mistake; keep that history so nothing re-downloads.
if [ -f da.tx ] && [ ! -f da.txt ]; then
mv da.tx da.txt
fi
yt-dlp --trim-filenames 32 --download-archive da.txt -x 'https://www.youtube.com/playlist?list=PLGq1OdqDZtGY'
}
