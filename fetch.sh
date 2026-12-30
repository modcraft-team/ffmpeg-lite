#!/bin/bash
set -euo pipefail
curl -fSL https://ffmpeg.org/releases/ffmpeg-8.1.4.tar.xz -o ffmpeg-8.1.4.tar.xz
curl -fSL https://ffmpeg.org/releases/ffmpeg-8.1.4.tar.xz.asc -o release.asc
curl -fSL https://ffmpeg.org/ffmpeg-devel.asc -o ffmpeg-devel.asc
