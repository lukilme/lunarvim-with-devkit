FROM lunvarvim-lunarvim:latest AS python

USER root

# 1 - Python runtime e ferramentas de sistema
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

USER dev

# 2 - Ferramentas de desenvolvimento Python
#     - pyright: LSP (type checking + autocomplete)
#     - black: formatador
#     - isort: ordenação de imports
#     - flake8: linter
#     - debugpy: debug adapter (DAP)
RUN pip3 install --user \
    pyright \
    black \
    isort \
    flake8 \
    debugpy

# 3 - Config específica do perfil Python
COPY profiles/python/config.lua /home/dev/.config/lvim/config.lua

# 4 - Parsers Treesitter extras para Python
RUN lvim --headless \
    -c "TSInstallSync python toml" \
    -c "qa" 2>/dev/null || true

ENTRYPOINT zsh
WORKDIR /app
