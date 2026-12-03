#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
for f in "$HOME" "$HOME/.ssh" "$HOME/.ssh/authorized_keys"; do
    if [ -e "$f" ]; then stat -c '%a %U:%G %n' -- "$f"; else printf '[UNKNOWN] Not found: %s\n' "$f"; fi
done
