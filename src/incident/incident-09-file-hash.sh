#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need stat sha256sum
f=''
cfk_read 'Absolute path of authorized LOCAL regular file (max 100 MiB): ' f
if [[ "$f" != /* || ! -f "$f" || -L "$f" ]]; then cfk_invalid; fi
size=$(stat -c %s -- "$f")
if [ "$size" -gt 104857600 ]; then cfk_invalid; fi
timeout 15s sha256sum -- "$f"
