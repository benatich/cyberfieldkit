#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need sysctl
kernel_inventory() {
    local proc_root=$1 key path value read_ok=0 read_error=0
    for key in kernel.randomize_va_space kernel.kptr_restrict kernel.dmesg_restrict net.ipv4.ip_forward net.ipv6.conf.all.forwarding net.ipv4.conf.all.accept_redirects net.ipv4.conf.all.send_redirects; do
        path="$proc_root/${key//./\/}"
        if [[ ! -e "$path" ]]; then
            printf '[UNKNOWN] %s: key absent or inaccessible in procfs\n' "$key"
        elif value=$(sysctl "$key" 2>&1); then
            printf '%s\n' "$value"
            read_ok=$((read_ok + 1))
        else
            printf '[UNKNOWN] %s: sysctl read failed: %s\n' "$key" "$value" >&2
            read_error=1
        fi
    done
    if (( read_error )); then return 1; fi
    if (( ! read_ok )); then return 69; fi
}
kernel_inventory /proc/sys
