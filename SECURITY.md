# Security policy

Use this toolkit only on systems you own or are authorized to administer. Review the exact command and the destination host before execution. Some commands require elevated privileges, inspect sensitive metadata or send DNS, ICMP, TLS or VPN diagnostic traffic. Never upload raw production logs, tokens, private keys or host inventories to this repository.

This collection is live triage, not a forensic acquisition tool. Reads can affect access times; sudo and SSH can generate logs. Optional commands may be missing, output truncated, or return partial results. A timeout is not a guarantee against uninterruptible kernel I/O. Review errors and validate findings independently. Docker group access is privileged. Do not add a user to that group just to use a snippet.

Report ordinary bugs through GitHub Issues with sanitized reproductions. For a security-sensitive issue, contact the maintainer through an available private channel; do not post exploit details or secrets publicly. No private vulnerability reporting channel is guaranteed at release. The maintained branch is `main` on a best-effort basis, with no support SLA.

## Candidate limitations

v1.2.0-rc.2 is not qualified. The shared runtime restores a standard PATH and explicitly wraps WebSSH commands in Bash. The token filter covers recognized formats only, on selected outputs, and cannot guarantee anonymization. No signing key or signed release is included. Checksum files alone do not authenticate the publisher. See [qualification gates](docs/QUALIFICATION.md).
