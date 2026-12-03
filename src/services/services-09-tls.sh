#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need openssl
host=''
cfk_read 'Authorized HTTPS DNS name: ' host
if [[ ! "$host" =~ ^[A-Za-z0-9][A-Za-z0-9.-]{0,252}$ ]]; then cfk_invalid; fi
printf 'Certificate metadata only; not chain or hostname verification.\n'
timeout 12s openssl s_client -connect "$host:443" -servername "$host" </dev/null | openssl x509 -noout -subject -issuer -dates
