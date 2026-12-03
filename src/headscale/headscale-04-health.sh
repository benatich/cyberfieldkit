#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need curl
target=''
cfk_read 'Authorized Headscale base URL (http://host:port or https://host): ' target
if [[ ! "$target" =~ ^https?://([A-Za-z0-9][A-Za-z0-9.-]*|\[[0-9A-Fa-f:]+\])(:[0-9]{1,5})?$ ]]; then cfk_invalid; fi
curl -fsS --max-time 10 -- "$target/health"
printf '\n'
