#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
f="$HOME/.ssh/authorized_keys"
if [ ! -e "$f" ]; then printf '[UNKNOWN] Default authorized_keys not found; custom locations not checked\n'; exit 69; fi
if [ ! -r "$f" ]; then printf '[DENIED] Cannot read authorized_keys\n'; exit 77; fi
ssh-keygen -lf "$f"
