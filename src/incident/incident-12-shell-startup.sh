#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
for f in /etc/profile /etc/bash.bashrc /etc/bashrc /etc/zsh /etc/profile.d; do
    if [ -e "$f" ]; then timeout 8s find "$f" -xdev -maxdepth 2 \( -type f -o -type l \) -printf '%TY-%Tm-%Td %TH:%TM %m %u %p -> %l\n'; else printf '[UNKNOWN] Not found or inaccessible: %s\n' "$f"; fi
done
