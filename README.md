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

- `ytdmo` — sample playlist: downloads it as audio into `/storage/emulated/0/Music/otaku`
- `ytpl audio|video <folder> '<playlist url>'` — download any playlist into a folder,
  as audio only or as video up to 720p
- `ytd_add <name> audio|video <folder> '<playlist url>'` — save your own playlist as a command
- `yt '<url>'` — download a video at up to 720p (keep the quotes if the URL contains `&`)
- `cdd` — `cd` to `/storage/emulated/0/Download`

Each folder keeps a `da.txt` list of downloaded videos, so running a playlist
command again only fetches new ones.

## Your own playlists

Save a playlist once, then run it by name:

```
ytd_add ytd_my_rock audio /storage/emulated/0/Music/rock 'https://www.youtube.com/playlist?list=...'
ytd_my_rock
```

Use `video` instead of `audio` to keep the video. Running `ytd_add` again with
the same name replaces that command. The commands are saved in
`~/.config/yt-dlp-otify/playlists.sh`, which updates never touch; edit or delete
lines there to change or remove them.
