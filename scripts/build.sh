#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

BUILD_TYPE="${1:-Debug}"
BUILD_DIR="build/$BUILD_TYPE"

if command -v conan >/dev/null 2>&1 && [ -f conanfile.py ]; then
  conan install . -s build_type="$BUILD_TYPE" --build=missing
  preset="conan-$(tr '[:upper:]' '[:lower:]' <<< "$BUILD_TYPE")"
  if cmake --preset "$preset"; then
    cmake --build --preset "$preset" -j "$(nproc)"
  else
    # CMake < 3.19 has no preset support: configure via the toolchain directly
    cmake -B "$BUILD_DIR" -DCMAKE_TOOLCHAIN_FILE="$BUILD_DIR/generators/conan_toolchain.cmake"
    cmake --build "$BUILD_DIR" -j "$(nproc)"
  fi
else
  cmake -B "$BUILD_DIR" -DCMAKE_BUILD_TYPE="$BUILD_TYPE"
  cmake --build "$BUILD_DIR" -j "$(nproc)"
fi

# Expose compile_commands.json at the repo root for clang-tidy / clangd
ln -sf "$(pwd)/$BUILD_DIR/compile_commands.json" "$(pwd)/compile_commands.json"
