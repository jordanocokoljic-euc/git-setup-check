#!/usr/bin/env sh

set -eu

working_dir="$(pwd)"
temp_dir="$working_dir/.$(cat /dev/random | LC_ALL='C' tr -cd 'a-f0-9' | head -c 12)"

cleanup() {
  cd "$working_dir"
  rm -rf "$temp_dir"
}

trap cleanup EXIT

mkdir -p "$temp_dir"
cd "$temp_dir"

git init >/dev/null
git commit --allow-empty --allow-empty-message -m '' >/dev/null

if ! git verify-commit HEAD 2>&1 | grep -q "Good \x22git\x22 signature for $(git log --format='%ae' HEAD)"; then
  echo 'Commit signing was not set up correctly.'
  exit 1
fi
