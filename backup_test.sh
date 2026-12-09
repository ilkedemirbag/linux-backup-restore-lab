#!/usr/bin/env bash
set -eu

cd -- "$(dirname -- "$0")"
test_dir=$(mktemp -d)
trap 'rm -r -- "$test_dir"' EXIT

tar -czf "$test_dir/site-backup.tar.gz" index.html
mkdir "$test_dir/restored"
tar -xzf "$test_dir/site-backup.tar.gz" -C "$test_dir/restored"

if cmp -s index.html "$test_dir/restored/index.html"; then
    echo "PASS: Restored file matches the original."
else
    echo "FAIL: Restored file could not be verified."
    exit 1
fi
