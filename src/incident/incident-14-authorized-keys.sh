#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
account=''
cfk_read 'Authorized local account name: ' account
if [[ ! "$account" =~ ^[A-Za-z_][A-Za-z0-9_.-]*[$]?$ ]]; then cfk_invalid; fi
entry=$(awk -F: -v u="$account" '$1==u {print $6; exit}' /etc/passwd)
if [[ "$entry" != /* || "$entry" == / ]]; then printf '[UNKNOWN] Local account or suitable home not found\n'; exit 69; fi
printf 'Home: %s. Verify this is a local filesystem before proceeding; custom AuthorizedKeysFile is not assessed.\n' "$entry"
answer=''
cfk_read 'Type LOCAL to confirm: ' answer
if [ "$answer" != LOCAL ]; then cfk_invalid; fi
f="$entry/.ssh/authorized_keys"
if ! cfk_root test -f "$f"; then printf '[UNKNOWN] Not found or inaccessible\n'; exit 69; fi
cfk_root timeout 8s stat -c '%y %a %U:%G %n' -- "$f"
cfk_root timeout 8s ssh-keygen -lf "$f"
