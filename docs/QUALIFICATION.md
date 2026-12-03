# Qualification / release gate

Status: **BLOCKED — candidate only.** Container CI has passed; stable release qualification remains incomplete. Checking a UI checklist is not test evidence.

## Required before stable release

1. **PASS (automated scope):** deterministic build, Bash and outer-shell syntax, regression fixtures and checksum verification.
2. **PASS (container CI):** ShellCheck and regression suites passed on Debian 12, Debian 13 and Ubuntu 24.04. Each of the 14 distinct tests ran as root and non-root on each image (84 successful test executions). The lint step executed successfully in all three jobs. Evidence: [run #47212337050](https://github.com/benatich/cyberfieldkit/actions/runs/47212337050), tested commit `ecbf89acfa7d0172a019574466ce884651ad21c1`. See [VALIDATION.md](VALIDATION.md) for scope and prior failed run.
3. **PENDING:** Real Debian 12 and Ubuntu 24.04 VMs: validate systemd, sudo denied, auditd, AppArmor, UFW/nftables, Docker, missing dependencies and active/inactive/absent service states. Record command, distribution, versions, privilege level, output and status. RHEL qualification and SELinux/firewalld coverage remain pending. A container is not equivalent to a VM.
4. **PENDING:** Test generated snippets on WebSSH iPad with Bash, Dash and Zsh login shells; include terminal echo, interactive prompts, sudo, cancellation and repeated execution. Follow IPAD-ACCEPTANCE.md. Pilot import separately from existing entries.
5. **PENDING:** Review the remaining legacy command semantics and partial outputs. No false compliance or security-absence verdicts. Review redaction coverage and keep raw outputs private. Review cron contents, user startup files, custom key paths and wider SUID inventory separately with authorized local scope.
6. **PENDING:** Review code and licensing, scan for secrets, create a release from an approved commit. Use a configured and independently trusted signing key: `git tag -s v1.2.0 -m "CyberFieldKit v1.2.0"`, verify with `git tag -v v1.2.0`. Sign the artifact checksum manifest separately and distribute the public-key fingerprint through a trusted channel. Do not generate or publish a private signing key in the repository. A signed tag authenticates the tag, not a separately modified Gist.
7. **PENDING:** Publish the release and the reviewed WebSSH Gist only after all gates pass. Verify the Gist contents against the approved generated files. Do not modify the existing personal Gist.

## Scope and limitations

The candidate source has passed the documented container CI at the tested commit. This does not establish production qualification, actual WebSSH device compatibility or comprehensive coverage of every diagnostic. Generated WebSSH snippets must be built from source; no candidate Gist or stable release has been published. Community evaluation is welcome within the documented limits. The candidate is not a full IR platform, and token filtering is not reliable anonymization. A fully signed release cannot be produced without the maintainer's signing process.
