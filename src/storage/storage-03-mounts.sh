#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need findmnt
printf '[INFO] Output preview; not exhaustive.\n'
(findmnt -rn -o TARGET,SOURCE,FSTYPE | sed -n "1,100p")
