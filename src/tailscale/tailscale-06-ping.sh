#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need tailscale
(target=''; cfk_read 'IP VPN du pair autorisé : ' target; if [[ "$target" =~ ^[0-9A-Fa-f:.]+$ ]]; then timeout 15s tailscale ping -c 3 "$target"; else cfk_invalid; fi)
