#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
printf 'Enabled units and recently modified local system unit entries (not full persistence coverage).\n'
systemctl list-unit-files --state=enabled --no-pager
if [ -d /etc/systemd/system ]; then timeout 10s find /etc/systemd/system -xdev -maxdepth 3 \( -type f -o -type l \) -mtime -7 -printf '%TY-%Tm-%Td %TH:%TM %p -> %l\n'; fi
