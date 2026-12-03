#!/usr/bin/env bash

set -Eeuo pipefail

# Diretório onde está localizado este script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

COMPOSE_FILE="$ROOT_DIR/docker-compose.yml"
BUILD_LOG="$ROOT_DIR/build.log"

echo "================================"
echo "       LunarVim Docker"
echo "================================"

# Diretório do projeto
PROJECT_DIR="${1:-$PWD}"

if [ ! -d "$PROJECT_DIR" ]; then
    echo "Erro: diretório inexistente: $PROJECT_DIR"
    exit 1
fi

PROJECT_DIR="$(realpath "$PROJECT_DIR")"

echo "Projeto: $PROJECT_DIR"

# Verificações
if ! command -v docker >/dev/null 2>&1; then
    echo "Erro: Docker não encontrado."
    exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
    echo "Erro: Docker Compose não disponível."
    exit 1
fi

if [ ! -f "$COMPOSE_FILE" ]; then
    echo "Erro: docker-compose.yml não encontrado."
    exit 1
fi

# Configuração
mkdir -p "$ROOT_DIR/config"
touch "$ROOT_DIR/config/config.lua"

# Build
echo ""
echo "Construindo imagem Docker..."

if ! docker build -t lunvarvim-lunarvim "$ROOT_DIR" 2>&1 | tee "$BUILD_LOG"; then
    echo "Erro durante o build. Consulte: $BUILD_LOG"
    exit 1
fi

# Inicialização
echo ""
echo "Iniciando LunarVim..."

export PROJECT_DIR

docker compose \
    -f "$COMPOSE_FILE" \
    run --rm lunarvim