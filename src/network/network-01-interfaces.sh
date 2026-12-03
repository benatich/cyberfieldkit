#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ip
ip -br addr; ip -4 route; ip -6 route
