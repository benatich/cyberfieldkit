#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(cfk_root iptables -S INPUT; cfk_root iptables -S FORWARD; cfk_root ip6tables -S INPUT; cfk_root ip6tables -S FORWARD)
