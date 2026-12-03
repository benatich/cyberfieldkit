# Qualification / release gate

Status: BLOCKED — candidate only. Checking a UI checklist is not test evidence.

## Required before stable release

1. Local deterministic build, Bash and outer-shell syntax, regression fixtures and checksum verification.
2. ShellCheck with no unreviewed findings. CI matrix includes Debian 12, Debian 13 and Ubuntu 24.04 containers, with ordinary-user test execution; the workflow is supplied but has not been run by this package.
3. Real Debian 12 and Ubuntu 24.04 VMs: validate systemd, sudo denied, auditd, AppArmor, UFW/nftables, Docker, missing dependencies and active/inactive/absent service states. Record command, distribution, versions, privilege level, output and status. RHEL qualification and SELinux/firewalld coverage remain pending. A container is not equivalent to a VM.
4. Test generated snippets on WebSSH iPad with Bash, Dash and Zsh login shells; include terminal echo, interactive prompts, sudo, cancellation and repeated execution. Follow IPAD-ACCEPTANCE.md. Pilot import separately from existing entries.
5. Review the remaining legacy command semantics and partial outputs. No false compliance or security-absence verdicts. Review redaction coverage and keep raw outputs private. Review cron contents, user startup files, custom key paths and wider SUID inventory separately with authorized local scope.
6. Review code and licensing, scan for secrets, create a release from an approved commit. Use a configured and independently trusted signing key: `git tag -s v1.2.0 -m "CyberFieldKit v1.2.0"`, verify with `git tag -v v1.2.0`. Sign the artifact checksum manifest separately and distribute the public-key fingerprint through a trusted channel. Do not generate or publish a private signing key in the repository. A signed tag authenticates the tag, not a separately modified Gist.
7. Publish the release and the reviewed WebSSH Gist only after all gates pass. Verify the Gist contents against the approved generated files. Do not modify the existing personal Gist.

## Scope and limitations

This RC provides executable fixtures and a proposed CI workflow, not evidence that CI or production qualification ran. No stable release or Gist publication is performed by this package. Candidate source may be pushed for CI with explicit maintainer approval. The candidate is not a full IR platform, and token filtering is not reliable anonymization. A fully signed release cannot be produced without the maintainer's signing process.
