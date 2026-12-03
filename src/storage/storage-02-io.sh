#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need iostat
iostat -xz -y 1 5
