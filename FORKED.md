# Why this fork exists

`semver-tool-posix` is a fork of
[fsaintjacques/semver-tool@v3.4.0](https://github.com/fsaintjacques/semver-tool/tree/3.4.0). This
fork was started so the tool can run unchanged under `dash`, `busybox ash`, Alpine and other
minimal containers, embedded systems, and any host where `/bin/sh` is not Bash.

Version 4.0.0 was the point where the implementation was rewritten from the ground up as
POSIX-compliant `sh`.

## Additional changes

Alongside portability, the fork makes a few deliberate improvements:

- **Modular source layout.** The upstream monolith is split into `src/semver_validate.sh`,
  `semver_get.sh`, `semver_compare.sh`, `semver_diff.sh`, and `semver_bump.sh`, with a small
  dispatcher in `src/semver`. `bin/build.sh` bundles them back into a single self-contained script,
  so end users still get one file.
- **Clearer, POSIX-style exit codes.** Usage and validation failures exit `2` instead of the
  upstream blanket `1`, and errors name the specific problem (for example, an unknown bump part)
  rather than printing the full usage text.
- **Version normalization.** Leading `v`/`V` prefixes are stripped from the working value instead
  of being passed through unchanged.
- **Self-contained packaging.** A `VERSION` file is the single source of truth, `bin/install.sh`
  provides a one-line installer, and the shellspec test suite and getoptions parser are vendored so
  the project builds and tests with no external dependencies.
- **Continued versioning.** This fork starts its own release line at 4.x, independent of upstream
  releases after 3.4.0.

## What is intentionally unchanged

- The CLI commands, arguments, and output format.
- Semver 2.0.0 validation and precedence rules.
- The Apache License 2.0 and the original copyright notice. See [LICENSE](./LICENSE).

## Relationship to upstream

This is not a drop-in replacement for upstream development. It tracks upstream behavior at the
3.4.0 baseline and diverges where POSIX compliance requires it. Bug reports that also affect
upstream should generally be filed there; changes specific to this fork belong in this repository.
