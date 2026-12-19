#!/bin/sh
# A missing language package must fail without requiring build tools.
set -eu
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
mkdir "$scratch/image"
cd "$scratch/image"
if sh "$script_dir/../mklang.sh" __missing_test_language__ >output 2>&1; then
    echo "Expected a nonzero exit status for a missing language package" >&2
    exit 1
fi
grep -q 'language package' output
echo "PASS: missing language package returns failure"
