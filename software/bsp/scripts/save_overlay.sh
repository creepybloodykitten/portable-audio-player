#!/usr/bin/env bash
set -euo pipefail

# Скрипт обратный apply_overlay - если поменять что либо в sdk/ (например через menuconfig внутри контейнера) то данные изменения сохранятся в overlay/

BSP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SDK_DIR="$BSP_DIR/sdk"
OVERLAY_DIR="$BSP_DIR/overlay"

changed=$(git -C "$SDK_DIR" diff --name-only)
if [ -z "$changed" ]; then
    echo "В sdk/ нет изменённых файлов."
    exit 0
fi

while IFS= read -r rel; do
    mkdir -p "$OVERLAY_DIR/$(dirname "$rel")"
    cp "$SDK_DIR/$rel" "$OVERLAY_DIR/$rel"
    echo "[SAVED]  $rel -> overlay/$rel"
done <<< "$changed"
