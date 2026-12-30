#!/bin/bash
set -euo pipefail
export SOURCE_DATE_EPOCH=1704067200
# Run from the extracted relink kit. Replace the desired archive first.
bash link-command.txt
x86_64-w64-mingw32-strip -o ffmpeg-lite.exe ffmpeg_g.exe
