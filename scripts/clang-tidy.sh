#!/usr/bin/env bash
# Runs clang-tidy on the given files. pre-commit installs the pinned version.
set -euo pipefail

build_dir="build/dev"

if [[ ! -f "$build_dir/compile_commands.json" ]]; then
    echo "Run 'cmake --preset dev' first. clang-tidy needs its compile_commands.json." >&2
    exit 1
fi

# On a Mac, clang-tidy has to be told where Apple keeps the C++ headers.
if [[ "$(uname)" == "Darwin" ]]; then
    SDKROOT="${SDKROOT:-$(xcrun --show-sdk-path)}"
    export SDKROOT
fi

clang-tidy --quiet -p "$build_dir" "$@"
