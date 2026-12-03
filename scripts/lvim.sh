#!/usr/bin/env bash

# Uso:
#   lvim                  → abre o diretório atual
#   lvim caminho/projeto  → abre o projeto especificado como root

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/../config/config.lua"

# Resolve o diretório alvo
if [ $# -ge 1 ]; then
    TARGET="$(realpath "$1")"
else
    TARGET="$(pwd)"
fi

if [ ! -d "$TARGET" ]; then
    echo "Erro: diretório não encontrado: $TARGET"
    exit 1
fi

echo "Abrindo: $TARGET"

docker run --rm -it \
    -v "$TARGET":/app \
    -v "$HOME/.ssh/":/home/dev/.ssh/:ro \
    -v "$CONFIG_FILE":/home/dev/.config/lvim/config.lua \
    -v /var/run/docker.sock:/var/run/docker.sock:ro \
    -v lvim-data:/home/dev/.local/share \
    -v lvim-cache:/home/dev/.cache \
    -v lvim-state:/home/dev/.local/state \
    --workdir /app \
    shieldwalll/lunarvim
