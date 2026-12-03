#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[INFO] Output preview; not exhaustive.\n'
(ps -eo state,pid,ppid,user,wchan:25,comm | awk 'NR==1 || $1 ~ /^D/' | sed -n "1,60p")
