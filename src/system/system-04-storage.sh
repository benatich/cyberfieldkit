#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
timeout 8s df -lhT -x tmpfs -x devtmpfs; lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
