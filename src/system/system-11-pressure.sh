#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
found=0
for f in /proc/pressure/{cpu,memory,io}; do
    if [ -r "$f" ]; then found=1; printf '=== %s ===\n' "$f"; cat "$f"; else printf '[UNKNOWN] Unavailable: %s\n' "$f"; fi
done
if [ "$found" -eq 0 ]; then exit 69; fi
