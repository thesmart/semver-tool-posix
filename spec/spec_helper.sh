set -eu

spec_helper_precheck() {
  minimum_version "0.28.0"
  setenv "SEMVER_BIN=${SEMVER_BIN:-./src/semver}"
}
