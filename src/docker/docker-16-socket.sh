#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf 'Conventional rootful socket only; rootless and remote contexts may differ.\n'
if [ -S /var/run/docker.sock ]; then stat -c '%a %U:%G %n' /var/run/docker.sock; else printf '[UNKNOWN] Standard socket not found\n'; fi
if ! getent group docker; then printf '[UNKNOWN] docker group not resolved\n'; fi
