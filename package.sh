#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
# Use only the release binary. Never package test-modified.exe.
cp LICENSE README.md GCC-NOTICES.txt MINGW-NOTICES.txt dist/
tar --sort=name --owner=0 --group=0 --mtime=@1704067200 -czf dist/ffmpeg-lite-8.1.4-sources.tar.gz *.sh *.md *.txt LICENSE *.patch *.asc ffmpeg-8.1.4.tar.xz
cd dist
python3 - <<'PY'
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from pathlib import Path
with ZipFile('ffmpeg-lite-8.1.4-windows-x64.zip','w') as archive:
    for f in ['ffmpeg-lite.exe','LICENSE','README.md','GCC-NOTICES.txt','MINGW-NOTICES.txt']:
        archive.writestr(ZipInfo(f),Path(f).read_bytes(),compress_type=ZIP_DEFLATED)
PY
sha256sum ffmpeg-lite-8.1.4-windows-x64.zip ffmpeg-lite-8.1.4-sources.tar.gz relink.tar.gz >SHA256SUMS
sha256sum -c SHA256SUMS
