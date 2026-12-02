#shellcheck shell=sh
Describe 'semver general'
  It 'shows help with --help'
    When run command sh "$SEMVER_BIN" --help
    The first line of output should eq "Usage:"
  End

  It 'shows help with --help and extra args'
    When run command sh "$SEMVER_BIN" --help bump major 1.2.3
    The first line of output should eq "Usage:"
  End

  It 'shows version with --version'
    When run command sh "$SEMVER_BIN" --version
    The output should start with "semver:"
  End

  It 'exits with failure when no arguments'
    When run command sh "$SEMVER_BIN"
    The status should eq 2
    The stderr should be present
  End

  It 'exits with failure for unknown command'
    When run command sh "$SEMVER_BIN" foo
    The status should eq 2
    The stderr should include "Unknown command: foo"
  End
End
