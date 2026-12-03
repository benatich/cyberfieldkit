#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
if [ ! -r /proc/mdstat ]; then printf '[SKIP] /proc/mdstat unavailable; hardware RAID not assessed\n'; exit 69; fi
cat /proc/mdstat
