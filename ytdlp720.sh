#!/bin/bash

function cdd() {
cd /storage/emulated/0/Download
}
function yt(){
yt-dlp -S res:720 --trim-filenames 32 --download-archive da.txt $1
}

function ytdmo(){
cd /storage/emulated/0/Music/otaku
yt-dlp --trim-filenames 32 --download-archive da.tx -x 'https://www.youtube.com/playlist?list=PLGq1OdqDZtGY'

}


cp ytdlp720.sh ~/.bash_profile
