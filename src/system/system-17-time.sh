#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(timedatectl status; if command -v chronyc >/dev/null; then timeout 5s chronyc tracking; fi)
