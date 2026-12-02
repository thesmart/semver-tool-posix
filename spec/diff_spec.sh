#shellcheck shell=sh
Describe 'semver diff'
  It 'diffs versions (major)'
    When run command sh "$SEMVER_BIN" diff 1.2.3 2.3.4
    The output should eq "major"
  End

  It 'diffs versions (minor)'
    When run command sh "$SEMVER_BIN" diff 1.2.3 1.3.4
    The output should eq "minor"
  End

  It 'diffs versions (patch)'
    When run command sh "$SEMVER_BIN" diff 1.2.3 1.2.4
    The output should eq "patch"
  End

  It 'diffs versions (prerelease)'
    When run command sh "$SEMVER_BIN" diff 1.2.3-alpha 1.2.3-beta
    The output should eq "prerelease"
  End

  It 'diffs versions (equal)'
    When run command sh "$SEMVER_BIN" diff 1.2.3 1.2.3
    The output should eq ""
  End

  It 'fails on missing arguments (diff)'
    When run command sh "$SEMVER_BIN" diff
    The status should eq 2
    The stderr should be present
  End

  It 'fails on single argument (diff)'
    When run command sh "$SEMVER_BIN" diff 1.0.0
    The status should eq 2
    The stderr should be present
  End

  It 'fails on extra arguments (diff)'
    When run command sh "$SEMVER_BIN" diff 1.0.0 2.0.0 3.0.0
    The status should eq 2
    The stderr should be present
  End
End
