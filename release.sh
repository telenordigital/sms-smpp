#!/usr/bin/env bash
# Tags upstream master as a release; the Release workflow publishes it to Maven Central.
# Usage: ./release.sh [version]
set -euo pipefail

fail() { echo "$*" >&2; exit 1; }

cd "$(dirname "$0")"

remote=$(git remote -v | awk '/telenordigital\/sms-smpp(\.git)? \(push\)/ { print $1; exit }')
[[ -n $remote ]] || fail "No git remote points to telenordigital/sms-smpp"
git fetch -q --tags "$remote" master

# The pom version until it is released, then the next patch of the latest release.
pom=$(sed -n 's|^  <version>\(.*\)-SNAPSHOT</version>$|\1|p' pom.xml)
[[ $pom =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "pom.xml version must look like 1.2.3-SNAPSHOT"
if git rev-parse -q --verify "refs/tags/v$pom" >/dev/null; then
  IFS=. read -r major minor patch <<<"$(git tag -l 'v*' --sort=-v:refname | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | head -1 | cut -c2-)"
  next="$major.$minor.$((patch + 1))"
else
  next=$pom
fi

version=${1:-$next}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "Version must look like 1.2.3: $version"
! git rev-parse -q --verify "refs/tags/v$version" >/dev/null || fail "Tag v$version already exists"
[[ $(git rev-parse HEAD) == $(git rev-parse "$remote/master") ]] || fail "HEAD is not $remote/master"

read -rp "Release v$version from $(git log -1 --format='%h %s')? [y/N] " answer
[[ $answer == y ]] || fail "Aborted"
git tag -a "v$version" -m "Release $version"
git push "$remote" "refs/tags/v$version" || { git tag -d "v$version" >/dev/null; fail "Push failed, tag removed"; }
echo "Follow the release: https://github.com/telenordigital/sms-smpp/actions/workflows/release.yml"
