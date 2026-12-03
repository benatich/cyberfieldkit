#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_root sshd -T | cfk_grep -E "^(port|permitrootlogin|passwordauthentication|pubkeyauthentication|kbdinteractiveauthentication|allowtcpforwarding|x11forwarding|maxauthtries) "
