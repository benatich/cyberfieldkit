#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[INFO] Output preview; not exhaustive.\n'
ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | sed -n "1,15p"
