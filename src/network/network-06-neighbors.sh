#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ip
(ip -4 neigh show; ip -6 neigh show)
