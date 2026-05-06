#!/usr/bin/env bash
# Download a YouTube playlist as tagged MP3s with embedded thumbnails.
# Usage: ./download.sh <playlist_url> [output_dir]

set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <playlist_url> [output_dir]"
    echo "Example: $0 'https://www.youtube.com/playlist?list=PLxxxxxx' ~/Music"
    exit 1
fi

URL="$1"
OUTPUT_DIR="${2:-./downloads}"

mkdir -p "$OUTPUT_DIR"

yt-dlp \
    --extract-audio \
    --audio-format mp3 \
    --audio-quality 0 \
    --embed-thumbnail \
    --add-metadata \
    --download-archive "$OUTPUT_DIR/.archive.txt" \
    --ignore-errors \
    --no-overwrites \
    -o "$OUTPUT_DIR/%(playlist_title)s/%(playlist_index)03d - %(title)s.%(ext)s" \
    "$URL"

echo ""
echo "Done. Files saved to: $OUTPUT_DIR"
