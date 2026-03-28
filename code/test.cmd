#!/usr/bin/env bash

set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$SOURCE_DIR/.."
BIN="$ROOT_DIR/build/byte-count"

# Build first
"$SOURCE_DIR/build.cmd"

# Setup temp dir, clean up on exit
TMPDIR_TEST="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_TEST"' EXIT

PASSED=0
FAILED=0

pass() {
    echo "  PASS: $1"
    PASSED=$((PASSED + 1))
}

fail() {
    echo "  FAIL: $1 — $2"
    FAILED=$((FAILED + 1))
}

# Test 1: known-size file
echo "hello" > "$TMPDIR_TEST/five_nl.txt"  # 6 bytes: h e l l o \n
OUTPUT=$("$BIN" "$TMPDIR_TEST/five_nl.txt")
if [ "$OUTPUT" = "6" ]; then
    pass "known-size file"
else
    fail "known-size file" "expected 6, got $OUTPUT"
fi

# Test 2: empty file
touch "$TMPDIR_TEST/empty.txt"
OUTPUT=$("$BIN" "$TMPDIR_TEST/empty.txt")
if [ "$OUTPUT" = "0" ]; then
    pass "empty file"
else
    fail "empty file" "expected 0, got $OUTPUT"
fi

# Test 3: missing file
set +e
OUTPUT=$("$BIN" "$TMPDIR_TEST/nonexistent.txt" 2>&1)
EXIT_CODE=$?
set -e
if [ "$EXIT_CODE" -ne 0 ]; then
    pass "missing file exits non-zero"
else
    fail "missing file exits non-zero" "expected non-zero exit, got 0"
fi

# Test 4: no arguments
set +e
OUTPUT=$("$BIN" 2>&1)
EXIT_CODE=$?
set -e
if [ "$EXIT_CODE" -ne 0 ] && echo "$OUTPUT" | grep -q "usage"; then
    pass "no arguments shows usage"
else
    fail "no arguments shows usage" "exit=$EXIT_CODE output=$OUTPUT"
fi

# Test 5: --version
OUTPUT=$("$BIN" --version)
if echo "$OUTPUT" | grep -q "byte-count"; then
    pass "--version"
else
    fail "--version" "expected version string, got $OUTPUT"
fi

echo ""
echo "$PASSED passed, $FAILED failed"
[ "$FAILED" -eq 0 ]
