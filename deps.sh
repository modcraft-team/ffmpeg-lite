#!/bin/bash
set -euo pipefail
apt-get update
apt-get install -y --no-install-recommends gcc-mingw-w64-x86-64-posix=14.2.0-19+27+b1 nasm=2.16.03-1 python3
