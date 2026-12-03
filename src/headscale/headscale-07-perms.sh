#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf 'Conventional package paths only; custom paths may differ. No file contents.\n'
for f in /etc/headscale/config.yaml /etc/headscale/policy.json /var/lib/headscale /var/lib/headscale/noise_private.key /var/lib/headscale/db.sqlite; do
    if cfk_root test -e "$f"; then cfk_root stat -c '%a %U:%G %n' -- "$f"; else printf '[UNKNOWN] Path absent or inaccessible: %s\n' "$f"; fi
done
