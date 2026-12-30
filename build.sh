#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
root=$PWD
dest=$root/dist
mkdir -p "$dest"
work=$(mktemp -d)
export GNUPGHOME=$work/gnupg
mkdir -m700 "$GNUPGHOME"
gpg --batch --import ffmpeg-devel.asc
gpg --batch --status-fd 1 --verify release.asc ffmpeg-8.1.4.tar.xz | grep 'VALIDSIG FCF986EA15E6E293A5644F10B4322F04D67658D8 '
echo '8155bdaf6640bfcec206d543a152832d1737a225eb64edf7d9e4f912f0f04bac  ffmpeg-8.1.4.tar.xz' | sha256sum -c -
tar xf ffmpeg-8.1.4.tar.xz -C "$work"
cd "$work/ffmpeg-8.1.4"
patch -p1 < "$root/audio-only.patch"
export SOURCE_DATE_EPOCH=1704067200
source "$root/configure.sh"
make -j6 V=1 ffmpeg.exe >"$dest/make.log" 2>&1
cp ffmpeg.exe "$dest/ffmpeg-lite.exe"
cp COPYING.LGPLv2.1 "$dest/"
cp ffbuild/config.mak "$dest/"
x86_64-w64-mingw32-objdump -p ffmpeg.exe | grep 'DLL Name'
grep -E 'gcc .* -o ffmpeg_g.exe ' "$dest/make.log" >link-command.txt
find fftools -name '*.o' >objects.txt
tar czf "$dest/relink.tar.gz" -T objects.txt lib*/lib*.a link-command.txt
sha256sum "$dest/ffmpeg-lite.exe"
