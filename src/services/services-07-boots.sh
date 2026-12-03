#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[INFO] Output preview; not exhaustive.\n'
(journalctl --list-boots --no-pager | tail -15)
