#!/usr/bin/env bash
# Builds the app icon from the same CupGlyph the menu bar draws, so the two
# always match. It also refreshes the README's icon and menu bar cup images in
# assets/. With --dev it draws Shorty Dev's icon and leaves assets/ alone.
# Usage: Packaging/make-icon.sh [--dev] OUTPUT.icns
set -euo pipefail

DEV=0
if [[ "${1:-}" == "--dev" ]]; then
  DEV=1
  shift
fi

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 [--dev] OUTPUT.icns" >&2
  exit 2
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="${ROOT_DIR}/.cache/make-icon"
mkdir -p "${BUILD_DIR}"

swiftc -O \
  -module-cache-path "${CLANG_MODULE_CACHE_PATH:-${ROOT_DIR}/.cache/clang}" \
  -o "${BUILD_DIR}/make-icon" \
  "${ROOT_DIR}/Sources/Shorty/CupGlyph.swift" \
  "${ROOT_DIR}/Packaging/MakeIcon/main.swift"

if [[ "${DEV}" -eq 1 ]]; then
  "${BUILD_DIR}/make-icon" --dev "$1"
else
  "${BUILD_DIR}/make-icon" "$1" "${ROOT_DIR}/assets"
fi
