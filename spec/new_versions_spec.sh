#!/bin/sh
# Specs for scripts/new_versions.sh. Run from the repository root: sh spec/new_versions_spec.sh
set -eu

handled=$(mktemp)
trap 'rm -f "$handled"' EXIT
failures=0

# it DESCRIPTION CHANNEL HANDLED PACKAGE_VERSIONS EXPECTED, lists separated by spaces
it() {
  printf '%s\n' "$3" | tr ' ' '\n' > "$handled"
  actual=$(printf '%s\n' "$4" | tr ' ' '\n' | scripts/new_versions.sh "$2" "$handled" | tr '\n' ' ' | sed 's/ $//')
  if [ "$actual" = "$5" ]; then
    printf 'ok: %s\n' "$1"
  else
    printf 'FAIL: %s\n  expected: %s\n  actual:   %s\n' "$1" "$5" "$actual"
    failures=$((failures + 1))
  fi
}

it "picks a release newer than the handled ones" \
  stable "2.11.3 2.12.0" "2.11.3-1 2.12.0-1 2.12.1-1" "2.12.1"

it "skips a release older than the newest handled one" \
  stable "2.12.1" "2.11.4-1 2.12.1-1" ""

it "picks a patch release while an RC of the next minor is handled" \
  stable "2.11.3 2.12.0-rc.1" "2.11.3-1 2.11.4-1" "2.11.4"

it "names a tilde pre-release as its tag" \
  prerelease "2.11.3" "2.12.0~rc.1-1 2.12.0~rc.2-1" "2.12.0-rc.1 2.12.0-rc.2"

it "skips a handled tilde pre-release" \
  prerelease "2.11.3 2.12.0-rc.1" "2.12.0~rc.1-1 2.12.0~rc.2-1" "2.12.0-rc.2"

it "skips a pre-release once its release is handled" \
  prerelease "2.12.0" "2.12.0~rc.2-1 2.12.0-rc.3-1" ""

it "skips alphas" \
  prerelease "2.11.3" "2.12.0~alpha.1-1 2.12.0-alpha.2-1" ""

it "picks everything when nothing is handled" \
  stable "" "2.12.0-1" "2.12.0"

exit "$failures"
