@echo off
REM Download a YouTube playlist as tagged MP3s with embedded thumbnails.
REM Usage: download.bat <playlist_url> [output_dir]

if "%~1"=="" (
    echo Usage: %~nx0 ^<playlist_url^> [output_dir]
    echo Example: %~nx0 "https://www.youtube.com/playlist?list=PLxxxxxx" "D:\Music"
    exit /b 1
)

set "URL=%~1"
set "OUTPUT_DIR=%~2"
if "%OUTPUT_DIR%"=="" set "OUTPUT_DIR=.\downloads"

if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

yt-dlp ^
    --extract-audio ^
    --audio-format mp3 ^
    --audio-quality 0 ^
    --embed-thumbnail ^
    --add-metadata ^
    --download-archive "%OUTPUT_DIR%\.archive.txt" ^
    --ignore-errors ^
    --no-overwrites ^
    -o "%OUTPUT_DIR%\%%(playlist_title)s\%%(playlist_index)03d - %%(title)s.%%(ext)s" ^
    "%URL%"

echo.
echo Done. Files saved to: %OUTPUT_DIR%
