#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../.."

healthcheck() {
  cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
  cmake --build build
  test -x build/main
}

if ! command -v cmake >/dev/null || ! command -v g++ >/dev/null || ! command -v make >/dev/null; then
  sudo -n apt-get update
  sudo -n env DEBIAN_FRONTEND=noninteractive apt-get install -y cmake g++ make
fi

healthcheck