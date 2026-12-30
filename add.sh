#!/usr/bin/env bash
set -euo pipefail

if (($# < 2)); then
  printf 'Usage: %s "commit message" <file> [file ...]\n' "$0" >&2
  exit 2
fi

commit_message=$1
shift

git add -- "$@"
git commit -m "$commit_message" -- "$@"
git push origin HEAD
