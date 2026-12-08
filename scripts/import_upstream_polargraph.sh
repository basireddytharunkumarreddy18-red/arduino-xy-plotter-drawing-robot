#!/usr/bin/env bash
set -euo pipefail

# Import the original Polargraph desktop controller and Arduino Uno firmware.
# Upstream repositories remain credited and carry their own GPL-3.0 notices.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

FIRMWARE_URL="https://github.com/euphy/polargraph_server_a1.git"
CONTROLLER_URL="https://github.com/euphy/polargraphcontroller.git"
CONTROLLER_TAG="2017-11-01-20-30"

printf '\n==> Downloading Arduino Uno firmware from %s\n' "$FIRMWARE_URL"
git clone --depth 1 "$FIRMWARE_URL" "$TMP_DIR/polargraph_server_a1"

printf '\n==> Downloading Processing controller at tag %s\n' "$CONTROLLER_TAG"
git clone --depth 1 --branch "$CONTROLLER_TAG" "$CONTROLLER_URL" "$TMP_DIR/polargraphcontroller"

mkdir -p "$ROOT_DIR/firmware/polargraph_server_a1" "$ROOT_DIR/software/polargraphcontroller"

# Copy tracked working files, while deliberately excluding nested .git history.
rsync -a --delete --exclude='.git' "$TMP_DIR/polargraph_server_a1/" \
  "$ROOT_DIR/firmware/polargraph_server_a1/"
rsync -a --delete --exclude='.git' "$TMP_DIR/polargraphcontroller/" \
  "$ROOT_DIR/software/polargraphcontroller/"

# The controller distribution includes the upstream GPL-3.0 licence text.
if [[ -f "$ROOT_DIR/software/polargraphcontroller/gpl.txt" ]]; then
  mkdir -p "$ROOT_DIR/THIRD_PARTY_LICENSES"
  cp "$ROOT_DIR/software/polargraphcontroller/gpl.txt" \
    "$ROOT_DIR/THIRD_PARTY_LICENSES/GPL-3.0.txt"
fi

printf '\n==> Imported files:\n'
printf '    Firmware:   %s\n' "$ROOT_DIR/firmware/polargraph_server_a1"
printf '    Controller: %s\n' "$ROOT_DIR/software/polargraphcontroller"

printf '\nImportant hardware note:\n'
printf '%s\n' \
  'The upstream Uno firmware defaults to the Adafruit Motor Shield V1 driver (AFMotor).' \
  'Your recorded hardware lists L293D driver hardware, but the exact shield revision and' \
  'pin/library compatibility are not yet verified. Do not flash until this is checked.'
