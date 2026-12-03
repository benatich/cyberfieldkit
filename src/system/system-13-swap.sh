#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need swapon
(swapon --show; grep -E '^(MemAvailable|SwapTotal|SwapFree|Dirty|Writeback|Slab|SReclaimable):' /proc/meminfo)
