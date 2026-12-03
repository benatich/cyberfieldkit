#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ping
(target=''; cfk_read 'IP ou nom autorisé : ' target; if [[ "$target" =~ ^[A-Za-z0-9][A-Za-z0-9.:-]{0,252}$ || "$target" == ::1 ]]; then timeout 12s ping -c 4 -W 2 -- "$target"; else cfk_invalid; fi)
