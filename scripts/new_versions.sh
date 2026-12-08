#!/bin/sh
# Prints the LavinMQ versions that should be benchmarked next, one per line,
# written as their git tags are (2.12.0-rc.1).
#
# Usage: new_versions.sh stable|prerelease HANDLED_FILE < PACKAGE_VERSIONS
#
# PACKAGE_VERSIONS are apt versions such as 2.12.1-1 or 2.12.0~rc.1-1.
# HANDLED_FILE lists the versions already benchmarked or dispatched.
set -eu

[ $# -eq 2 ] || { sed -n '2,8s/^# \{0,1\}//p' "$0" >&2; exit 2; }
channel="$1"
handled="$2"

# Pre-releases are packaged as 2.12.0~rc.1 since 2.12 and as 2.11.0-rc.1 before.
# Alphas are skipped: install_lavinmq.sh doesn't know their repository.
as_tags() {
  sed -e 's/-1$//' -e 's/~/-/' | grep -v -e '-alpha\.' || true
}

# A tilde sorts a pre-release before its release, which a hyphen doesn't.
oldest_first() {
  sed -E 's/-(beta|rc)\./~\1./' | sort -V | sed 's/~/-/'
}

# Only versions newer than the newest handled one are new, so an RC is never
# benchmarked once its release is. A stable release compares with stable
# releases only: an RC of the next minor mustn't hide a patch of this one.
if [ "$channel" = stable ]; then
  newest_handled=$(grep -v -E -e '-(beta|rc)\.' "$handled" | oldest_first | tail -1)
else
  newest_handled=$(oldest_first < "$handled" | tail -1)
fi

as_tags | oldest_first | while IFS= read -r version; do
  grep -Fxq -e "$version" "$handled" && continue
  if [ -n "$newest_handled" ]; then
    newest=$(printf '%s\n%s\n' "$version" "$newest_handled" | oldest_first | tail -1)
    [ "$newest" = "$version" ] || continue
  fi
  printf '%s\n' "$version"
done
