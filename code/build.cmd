#!/usr/bin/env bash

set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$SOURCE_DIR/../build"

mkdir -p "$BUILD_DIR"
pushd "$BUILD_DIR" > /dev/null

clang -g "$SOURCE_DIR/byte_count.c" -o byte-count

popd > /dev/null
