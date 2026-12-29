termux-setup-storage                 # Allow termux to download files into your phone's storage
pkg update && pkg upgrade            # Update all packages
pkg install libexpat openssl python  # Install python
yes | pip install -U "yt-dlp[default]"     # Install yt-dlp with default dependencies
pkg install ffmpeg
