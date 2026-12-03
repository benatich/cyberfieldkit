#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
if [ -f /run/reboot-required ]; then cat /run/reboot-required; else printf "%s\n" "No reboot-required marker (Debian/Ubuntu convention only)"; fi
