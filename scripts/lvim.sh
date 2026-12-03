#!/usr/bin/env bash

# Uso:
#   lvim                             → abre o diretório atual (perfil default)
#   lvim caminho/projeto             → abre o projeto especificado (perfil default)
#   lvim caminho/projeto --profile python  → abre com perfil Python

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

IMAGE_BASE="lunvarvim-lunarvim"
PROFILE="default"
TARGET=""

# Parse de argumentos
while [[ $# -gt 0 ]]; do
    case "$1" in
        --profile)
            PROFILE="$2"
            shift 2
            ;;
        -*)
            echo "Opção desconhecida: $1"
            exit 1
            ;;
        *)
            TARGET="$1"
            shift
            ;;
    esac
done

# Resolve o diretório alvo
if [ -n "$TARGET" ]; then
    TARGET="$(realpath "$TARGET")"
else
    TARGET="$(pwd)"
fi

if [ ! -d "$TARGET" ]; then
    echo "Erro: diretório não encontrado: $TARGET"
    exit 1
fi

# Resolve imagem e config pelo perfil
if [ "$PROFILE" = "default" ]; then
    IMAGE="$IMAGE_BASE:latest"
    CONFIG_FILE="$ROOT_DIR/config/config.lua"
else
    IMAGE="$IMAGE_BASE:$PROFILE"
    CONFIG_FILE="$ROOT_DIR/profiles/$PROFILE/config.lua"

    if [ ! -f "$CONFIG_FILE" ]; then
        echo "Erro: perfil '$PROFILE' não encontrado em profiles/$PROFILE/"
        exit 1
    fi
fi

echo "Perfil : $PROFILE"
echo "Imagem : $IMAGE"
echo "Projeto: $TARGET"

docker run --rm -it \
    -v "$TARGET":/app \
    -v "$HOME/.ssh/":/home/dev/.ssh/:ro \
    -v "$CONFIG_FILE":/home/dev/.config/lvim/config.lua \
    -v /var/run/docker.sock:/var/run/docker.sock:ro \
    -v lvim-data:/home/dev/.local/share \
    -v lvim-cache:/home/dev/.cache \
    -v lvim-state:/home/dev/.local/state \
    --workdir /app \
    "$IMAGE"
