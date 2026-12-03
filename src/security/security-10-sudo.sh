#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
for g in cfk_root wheel docker; do
    if getent group "$g"; then :; else printf '[UNKNOWN] Group %s not resolved (absent or NSS error)\n' "$g"; fi
done
awk -F: '$3==0 {print $1 ": UID 0"}' /etc/passwd
