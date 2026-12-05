#!/usr/bin/env bash

# Скрипт загрузки репозитория licheerv nano w для сборки системы на основе Buildroot + sophgo компилятор

set -euo pipefail

BSP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SDK_DIR="$BSP_DIR/sdk"

if [ ! -d "$SDK_DIR" ]; then
    git clone --depth=1 https://github.com/sipeed/LicheeRV-Nano-Build.git "$SDK_DIR"
else
    echo "SDK уже скачан в $SDK_DIR"
fi

if [ ! -d "$SDK_DIR/host-tools" ]; then
    git clone --depth=1 https://github.com/sophgo/host-tools.git "$SDK_DIR/host-tools"
else
    echo "host-tools уже скачаны"
fi
