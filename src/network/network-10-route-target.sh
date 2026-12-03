#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ip
(target=''; cfk_read 'IP de destination : ' target; if [[ "$target" =~ ^[0-9A-Fa-f:.]+$ ]]; then ip route get "$target"; else cfk_invalid; fi)
