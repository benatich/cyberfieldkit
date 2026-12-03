#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need tailscale
timeout 30s tailscale netcheck
