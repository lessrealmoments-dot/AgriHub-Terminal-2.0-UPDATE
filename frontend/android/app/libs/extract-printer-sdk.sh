#!/usr/bin/env bash
# Extract Senraise H10P printer SDK into app/libs/ for Gradle.
set -euo pipefail
LIBS_DIR="$(cd "$(dirname "$0")" && pwd)"
ZIP="$LIBS_DIR/vendor/printer-release.zip"
DEST="$LIBS_DIR/printer-release.aar"

if [[ ! -f "$ZIP" ]]; then
  echo "Missing vendor zip: $ZIP" >&2
  exit 1
fi

if [[ -f "$DEST" ]]; then
  echo "Already present: $DEST"
  exit 0
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
unzip -q "$ZIP" -d "$TMP"
AAR="$(find "$TMP" -name 'printer-release.aar' -print -quit)"
if [[ -z "$AAR" ]]; then
  echo "printer-release.aar not found inside zip" >&2
  exit 1
fi
cp "$AAR" "$DEST"
echo "Extracted -> $DEST"
