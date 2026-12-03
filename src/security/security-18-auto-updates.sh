#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
systemctl show apt-daily.timer apt-daily-upgrade.timer unattended-upgrades.service --no-pager -p Id -p LoadState -p UnitFileState -p ActiveState
systemctl list-timers --all --no-pager 'apt-*'
printf 'Debian/Ubuntu mechanisms only; not a patch-compliance verdict.\n'
