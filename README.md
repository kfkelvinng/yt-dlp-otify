# yt-dlp-otify

Script and utilities for yt-dlp in Android becomes as good as Spotify.

## Install (Termux)

Quick install (`curl` comes with Termux):

```
bash -c "$(curl -fsSL https://raw.githubusercontent.com/kfkelvinng/yt-dlp-otify/main/get.sh)"
```

This downloads the scripts to `~/yt-dlp-otify` and runs `setup.sh` and
`install.sh`. Open a new Termux session afterwards to use the commands.

To update to the latest version later:

```
source ~/yt-dlp-otify/get.sh
```

This downloads the latest scripts again and re-runs `install.sh`, which loads the new commands into the current shell. Running it again never adds
a second line to `~/.bash_profile`.

Updating skips `setup.sh` (and its `pkg upgrade`) when `yt-dlp`, `ffmpeg` and
storage access are already there. To run it anyway:

```
YTDLP_OTIFY_SETUP=1 source ~/yt-dlp-otify/get.sh
```

Or, from a clone of this repo:

```
source setup.sh      # storage access, packages, python, yt-dlp, ffmpeg
source install.sh    # adds the helper functions to ~/.bash_profile
```

`install.sh` only appends a `source` line pointing at `ytdlp720.sh`, so your
existing `~/.bash_profile` is kept. Keep the repo folder where it is: the line
uses its path.

Upgrading from the old install, which copied `ytdlp720.sh` over
`~/.bash_profile`: remove those copied lines from `~/.bash_profile` first,
then run `install.sh`.

## Usage

- `ytdmo` — download the playlist as audio into `/storage/emulated/0/Music/otaku`
- `yt '<url>'` — download a video at up to 720p (keep the quotes if the URL contains `&`)
- `cdd` — `cd` to `/storage/emulated/0/Download`
