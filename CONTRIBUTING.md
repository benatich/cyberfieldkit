# Contributing

Contributions to defensive Linux administration are welcome.

1. Fork the repo and create a branch. Add a focused snippet under `snippets/` using `category-NN-purpose.sh`.
2. Keep it diagnostic-first, bounded when feasible, with no silent installation, configuration changes or destructive actions. Validate and quote input. Prefer local inspection and disclose network traffic.
3. Add a `webssh.json` entry (name, summary, OS, SF Symbol icon, root, danger and packages where relevant) and update the catalogue. Metadata is advisory, not a security sandbox.
4. Run `python3 scripts/validate.py`; regenerate `SHA256SUMS` using the command in the validator. Test on a disposable authorized host and explain what was actually tested.
5. Open a pull request with a purpose, supported distributions, dependencies, expected output, permissions and limitations. Sanitize all output. Do not include real credentials, private endpoints or personal identifiers.

By contributing you agree that your contribution is distributed under the project's MIT license. Keep third-party licensing intact; do not copy code of unknown provenance.
