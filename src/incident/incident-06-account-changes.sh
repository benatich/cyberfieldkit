#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
for f in /etc/passwd /etc/group /etc/shadow /etc/sudoers; do
    if cfk_root test -e "$f"; then cfk_root stat -c '%y %a %U:%G %n' -- "$f"; else printf '[UNKNOWN] Not found or inaccessible: %s\n' "$f"; fi
done
if cfk_root test -d /etc/sudoers.d; then cfk_root timeout 8s find /etc/sudoers.d -xdev -maxdepth 1 -type f -printf '%TY-%Tm-%Td %TH:%TM %p\n'; fi
