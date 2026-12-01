#!/usr/bin/env bash
set -eu

simulator="$1"
trace="$2"
expected="$3"

if output=$("$simulator" --replay "$trace" 2>&1); then
    printf 'Expected the replay to be rejected, but it exited 0.\nOutput:\n%s\n' "$output"
    exit 1
fi

if [[ "$output" != *"$expected"* ]]; then
    printf 'Expected a message containing:\n%s\n\nGot:\n%s\n' "$expected" "$output"
    exit 1
fi
