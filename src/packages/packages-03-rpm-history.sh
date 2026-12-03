#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[INFO] Output preview; not exhaustive.\n'
cfk_need rpm
timeout 15s rpm -qa --last | sed -n "1,30p"
