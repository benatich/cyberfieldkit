#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[INFO] Output preview; not exhaustive.\n'
(cat /etc/os-release; uname -a; lscpu | sed -n "1,25p")
