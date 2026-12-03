#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need getent
(target=''; cfk_read 'Nom DNS : ' target; if [[ "$target" =~ ^[A-Za-z0-9][A-Za-z0-9.-]{0,252}$ ]]; then timeout 8s getent ahosts "$target"; else cfk_invalid; fi)
