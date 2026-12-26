#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/PipiL0303/antigravity-chiikawa-christmas/archive/refs/heads/main.tar.gz"
TARGET="$HOME/.gemini/config/plugins/chiikawa-christmas"
SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]:-}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [[ -n "$SCRIPT_DIR" && -f "$SCRIPT_DIR/plugin.json" && -f "$SCRIPT_DIR/themes/chiikawa-xmas.json" ]]; then
  rm -rf "$TARGET"
  mkdir -p "$TARGET"
  cp "$SCRIPT_DIR/plugin.json" "$TARGET/"
  cp -r "$SCRIPT_DIR/themes" "$TARGET/"
  cp -r "$SCRIPT_DIR/assets" "$TARGET/"
else
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  echo "[1/2] Downloading Chiikawa Christmas theme from GitHub..."
  curl -fsSL "$REPO_URL" | tar -xz -C "$TMP_DIR"
  ROOT="$TMP_DIR/antigravity-chiikawa-christmas-main"
  echo "[2/2] Installing plugin..."
  rm -rf "$TARGET"
  mkdir -p "$TARGET"
  cp "$ROOT/plugin.json" "$TARGET/"
  cp -r "$ROOT/themes" "$TARGET/"
  cp -r "$ROOT/assets" "$TARGET/"
fi

echo "Installed Chiikawa Christmas -> $TARGET"
echo "Open in Antigravity: customization://chiikawa-christmas"
