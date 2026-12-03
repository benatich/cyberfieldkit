#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need pidstat
timeout 12s pidstat -u -r -d 1 3
