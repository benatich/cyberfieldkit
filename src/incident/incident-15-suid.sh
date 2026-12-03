#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf 'LIMITED INVENTORY: direct regular files in /usr/bin and /usr/sbin only; no symlink following or recursion. Other paths and capabilities are NOT assessed. Findings are not inherently malicious.\n'
for d in /usr/bin /usr/sbin; do
    if [ -d "$d" ]; then timeout 10s find "$d" -xdev -maxdepth 1 -type f -perm /6000 -printf '%m %u:%g %p\n'; fi
done
