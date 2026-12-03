#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
if command -v resolvectl >/dev/null; then resolvectl status; else cat /etc/resolv.conf; fi
