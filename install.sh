#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="$HOME/.gemini/config/plugins/video-master"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$(dirname "$TARGET_DIR")"

if [ -d "$TARGET_DIR" ]; then
  echo "Atualizando instalacao existente em $TARGET_DIR..."
  rm -rf "$TARGET_DIR"
fi

cp -R "$SOURCE_DIR" "$TARGET_DIR"
echo "Video Master instalado com sucesso em: $TARGET_DIR"
echo "Abra o Antigravity e peca qualquer tarefa de video ou audio!"
