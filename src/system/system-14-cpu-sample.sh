#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need mpstat
mpstat -P ALL 1 5
