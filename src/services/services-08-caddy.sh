#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(cfk_root timeout 15s caddy adapt --config /etc/caddy/Caddyfile --adapter caddyfile >/dev/null && echo 'Caddyfile adaptation OK (not full validation)')
