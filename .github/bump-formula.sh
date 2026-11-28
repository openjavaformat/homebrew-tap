#!/usr/bin/env bash
# Usage: .github/bump-formula.sh <version> <checksums_sha256.txt>
#
# Moves Formula/open-java-format.rb to <version>: each `url` takes the new release's download path,
# and each `sha256` line takes the checksum that the release's checksums_sha256.txt gives for the file
# named in the `url` line above it. A file missing from the checksums fails the script and leaves the
# formula as it was.
#
# Usage: .github/bump-formula.sh --current
#
# Prints the version that the formula installs now, read from its first `url`.
set -euo pipefail

formula=Formula/open-java-format.rb

if [ $# -eq 1 ] && [ "$1" = --current ]; then
  sed -n 's|^ *url "[^"]*/releases/download/\([^/"]*\)/.*|\1|p' "$formula" | sort -u | {
    if ! read -r current; then
      echo "No release download URL in $formula" >&2
      exit 1
    fi
    if read -r other; then
      echo "The URLs in $formula name more than one version: $current, $other" >&2
      exit 1
    fi
    echo "$current"
  }
  exit
fi
if [ $# -ne 2 ]; then
  echo "Usage: $0 <version> <checksums_sha256.txt> | $0 --current" >&2
  exit 2
fi
version=$1
checksums=$2

bumped=$(mktemp)
trap 'rm -f "$bumped"' EXIT

awk -v version="$version" -v checksums="$checksums" '
  BEGIN {
    while ((getline line < checksums) > 0) {
      n = split(line, field, /[ \t*]+/)
      if (n >= 2) sum[field[2]] = field[1]
    }
  }
  /^ +url "/ {
    sub(/\/releases\/download\/[^\/"]+\//, "/releases/download/" version "/")
    if (match($0, /open-java-format-[a-z]+(-glibc)?_[a-z0-9-]+"/)) file = substr($0, RSTART, RLENGTH - 1)
  }
  /^ +sha256 "/ {
    if (!(file in sum)) {
      print "No checksum for " (file == "" ? "a sha256 line without a url above it" : file) > "/dev/stderr"
      exit 1
    }
    sub(/"[0-9a-f]+"/, "\"" sum[file] "\"")
    file = ""
  }
  { print }
' "$formula" > "$bumped"

mv "$bumped" "$formula"
trap - EXIT
