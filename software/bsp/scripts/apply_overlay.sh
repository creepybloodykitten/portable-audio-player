#!/usr/bin/env bash
set -euo pipefail

# Скрипт для переноса файлов что требуется изменить(из overlay) в оригинальный репозиторий

BSP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SDK_DIR="$BSP_DIR/sdk"
OVERLAY_DIR="$BSP_DIR/overlay"

# Если файл был изменён в sdk/, но его убрали из overlay/ — возвращаем оригинал
while IFS= read -r rel; do
    [ -z "$rel" ] && continue
    if [ ! -f "$OVERLAY_DIR/$rel" ]; then
        echo "[REVERT] $rel"
        git -C "$SDK_DIR" checkout -- "$rel"
    fi
done < <(git -C "$SDK_DIR" diff --name-only)

# Копируем файлы из overlay/ в sdk/, только если содержимое отличается
while IFS= read -r -d '' src; do
    rel="${src#"$OVERLAY_DIR"/}"
    dst="$SDK_DIR/$rel"
    mkdir -p "$(dirname "$dst")"
    if [ ! -f "$dst" ] || ! cmp -s "$src" "$dst"; then
        echo "[APPLY]  $rel"
        cp "$src" "$dst"
    fi
done < <(find "$OVERLAY_DIR" -type f ! -name '.gitkeep' -print0)
