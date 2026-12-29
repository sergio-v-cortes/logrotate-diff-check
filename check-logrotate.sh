#!/usr/bin/env sh
set -eu
fail=0
while IFS= read -r line; do
  case "$line" in
    +*/var/cache/*) echo "warn: cache path rotated: $line" >&2; fail=2 ;;
  esac
done
exit "$fail"