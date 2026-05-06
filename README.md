# YouTube Playlist Audio Downloader

A simple wrapper around [yt-dlp](https://github.com/yt-dlp/yt-dlp) that downloads any public YouTube playlist as tagged MP3 files with embedded album art.

## What it does

Give it a playlist URL and it will:
- Download every video as an MP3 (highest quality)
- Embed the thumbnail as cover art
- Write title/artist/album metadata into the file tags
- Organize everything into a folder named after the playlist
- Number the tracks in playlist order
- Skip files you've already downloaded if you re-run it later

## Requirements

You need **yt-dlp** and **ffmpeg** installed.

### macOS
```bash
brew install yt-dlp ffmpeg
```

### Linux (Debian/Ubuntu)
```bash
sudo apt install ffmpeg
pip install -U yt-dlp
```

### Windows
```powershell
winget install yt-dlp.yt-dlp
winget install Gyan.FFmpeg
```

To check everything works:
```bash
yt-dlp --version
ffmpeg -version
```

## Usage

### macOS / Linux

```bash
chmod +x download.sh
./download.sh "https://www.youtube.com/playlist?list=PLxxxxxx"
```

Optional second argument for output folder:
```bash
./download.sh "https://www.youtube.com/playlist?list=PLxxxxxx" ~/Music/MyPlaylists
```

### Windows

```cmd
download.bat "https://www.youtube.com/playlist?list=PLxxxxxx"
```

Or with custom output:
```cmd
download.bat "https://www.youtube.com/playlist?list=PLxxxxxx" "D:\Music\MyPlaylists"
```

## Output

Files land in `./downloads/<Playlist Name>/` by default, like:

```
downloads/
└── Lo-Fi Beats To Study To/
    ├── 001 - Rainy Afternoon.mp3
    ├── 002 - Midnight Coffee.mp3
    └── 003 - Slow Train.mp3
```

A hidden `.archive.txt` file is also created so re-running the same command only downloads new additions to the playlist.

## Tweaking the defaults

Open `download.sh` (or `download.bat`) and change the flags:

| Flag | What it does |
|---|---|
| `--audio-format mp3` | Change to `m4a`, `opus`, `flac`, or `wav` |
| `--audio-quality 0` | 0 is best, 9 is worst (only affects mp3) |
| `--embed-thumbnail` | Remove if you don't want cover art |
| `--add-metadata` | Remove if you don't want ID3 tags |

For the full list of options: `yt-dlp --help`

## Private or age-restricted playlists

Add `--cookies-from-browser firefox` (or `chrome`, `edge`, `safari`) to the script. yt-dlp will read your logged-in session from that browser.

## Troubleshooting

**"yt-dlp: command not found"** — the install didn't add it to your PATH. Reopen your terminal, or use `python -m yt_dlp` instead.

**Downloads are slow / getting throttled** — try adding `--throttled-rate 100K` or update yt-dlp (`yt-dlp -U`); YouTube changes things often and yt-dlp updates frequently to keep up.

**"ERROR: Postprocessing"** — usually means ffmpeg isn't installed or isn't on your PATH.

## License

Public domain / do whatever you want with it. yt-dlp itself is [Unlicense](https://github.com/yt-dlp/yt-dlp/blob/master/LICENSE).
