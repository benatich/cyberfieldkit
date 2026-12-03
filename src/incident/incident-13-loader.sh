#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
for f in /etc/ld.so.preload /etc/ld.so.conf /etc/ld.so.conf.d; do
    if [ -e "$f" ]; then timeout 8s find "$f" -xdev -maxdepth 1 \( -type f -o -type l \) -printf '%TY-%Tm-%Td %TH:%TM %m %u %p -> %l\n'; else printf '[UNKNOWN] Not found or inaccessible: %s\n' "$f"; fi
done
