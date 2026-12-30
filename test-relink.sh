#!/bin/bash
# In a fresh build container with the same compiler, from the build repository root.
set -euo pipefail
root=$PWD
work=$(mktemp -d)
cd "$work"
tar xf "$root/dist/relink.tar.gz"
bash "$root/relink.sh"
cmp ffmpeg-lite.exe "$root/dist/ffmpeg-lite.exe"
tar xf "$root/ffmpeg-8.1.4.tar.xz"
cd ffmpeg-8.1.4
patch -p1 < "$root/audio-only.patch"
sed -i 's/return FFMPEG_VERSION;/return FFMPEG_VERSION "-relink-test";/' libavutil/version.c
export SOURCE_DATE_EPOCH=1704067200
source "$root/configure.sh"
make -j6 libavutil/libavutil.a
cp libavutil/libavutil.a "$work/libavutil/"
cd "$work"
bash "$root/relink.sh"
if cmp -s ffmpeg-lite.exe "$root/dist/ffmpeg-lite.exe"; then exit 1; fi
cp ffmpeg-lite.exe "$root/dist/test-modified.exe"
