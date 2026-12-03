#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
(systemctl list-timers --all --no-pager)
