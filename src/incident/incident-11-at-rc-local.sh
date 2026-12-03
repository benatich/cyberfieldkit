#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
if command -v atq >/dev/null; then cfk_root timeout 8s atq; else printf '[SKIP] atq unavailable\n'; fi
for f in /etc/rc.local /etc/rc.d/rc.local; do
    if cfk_root test -e "$f"; then cfk_root stat -c '%y %a %U:%G %n' -- "$f"; else printf '[UNKNOWN] Not found or inaccessible: %s\n' "$f"; fi
done
