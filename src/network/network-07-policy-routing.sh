#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need ip
(ip -4 rule; ip -6 rule; ip -4 route show table all; ip -6 route show table all)
