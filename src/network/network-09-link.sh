#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ip
printf '[INFO] Output preview; not exhaustive.\n'
(ip -br link; ip -o link show | sed -n "1,40p")
