#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ip
(ip -br addr show tailscale0; ip -s link show tailscale0)
