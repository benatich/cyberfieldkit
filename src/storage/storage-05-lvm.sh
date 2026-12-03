#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need pvs vgs lvs
cfk_root timeout 10s pvs
cfk_root timeout 10s vgs
cfk_root timeout 10s lvs -a -o lv_name,vg_name,lv_size,lv_attr
