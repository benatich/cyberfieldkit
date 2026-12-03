# Changelog

## v1.2.0-rc.2 — Qualification candidate

- Kernel parameter reads are independent; absent/inaccessible procfs keys report UNKNOWN, other read failures remain errors.
- Explicit limited scope for SUID/SGID inventory.
- Source-only Git layout; CI generates distributions from sources and runs root and ordinary-user regressions.
- Added missing-IPv6 and failed-read fixtures; WebSSH wrapper size/echo remains a device acceptance gate.
- No stable release or Gist update.

## v1.2.0-rc.1 — Reliability candidate

- Deterministic Bash and WebSSH outputs, standard PATH and shared runtime.
- Explicit invalid-input and missing-capability states; pipeline failure propagation.
- Partial token masking expanded; no anonymization claim.
- Generic service probes and configurable Headscale health endpoint.
- Five bounded persistence inventories, fuller cron metadata and process tree, structured Docker health.
- Regression fixtures and proposed CI with mandatory ShellCheck. No stable release qualification or publication.

## v1.1.1 — Community Edition

- Retains 112 snippets in 10 modules from v1.1.0; removes references to a personal service from the service health and log snippets, and updates generic labels.
- Clarifies that the Debian/Ubuntu reboot marker is distribution-specific.
- Replaces Caddy full validation with Caddyfile adaptation without printing the generated configuration. Not a complete validation.
- Adds public-facing dark cyber-themed README, French guide, MIT license, safety and contribution policy, and a reproducible manifest/syntax validator.
- Keeps the original personal Gist separate. The community Gist includes the license notice.

## v1.1.0

112 diagnostic snippets; adds performance, storage, network, Docker, VPN and incident triage coverage.

## v1.0.0

Initial 37-snippet diagnostic collection.
