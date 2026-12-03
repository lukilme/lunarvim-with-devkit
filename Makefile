.DEFAULT_GOAL := help

IMAGE := lunvarvim-lunarvim
COMPOSE := docker compose -f docker-compose.yml

PROJECT_DIR ?= $(CURDIR)
PROJECT_DIR := $(abspath $(PROJECT_DIR))

.PHONY: help init build up open down logs clean rebuild update shell volumes install install-fonts uninstall \
        profile-build profile-rebuild

help: ## Exibe os comandos disponíveis
	@echo "LunarVim Docker - Comandos disponíveis:"
	@echo ""
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*##/ {printf "  %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

init: volumes ## Prepara a estrutura de configuração
	@mkdir -p config/lua scripts
	@touch config/config.lua
	@echo "Estrutura inicializada."

volumes: ## Cria os volumes Docker para persistir parsers e cache do LunarVim
	@docker volume create lvim-data
	@docker volume create lvim-cache
	@docker volume create lvim-state
	@echo "Volumes criados."

build: ## Constrói a imagem Docker
	@echo "Construindo imagem $(IMAGE)..."
	@docker build -t $(IMAGE) . 2>&1 | tee build.log

up: build open ## Constrói e inicia o LunarVim

open: ## Abre o LunarVim sem reconstruir a imagem
	@PROJECT_DIR="$(PROJECT_DIR)" $(COMPOSE) run --rm lunarvim

rebuild: ## Reconstrói a imagem sem utilizar cache
	@docker build --no-cache -t $(IMAGE) . 2>&1 | tee build.log

update: ## Atualiza plugins e parsers Treesitter dentro dos volumes (sem rebuild)
	@echo "Atualizando plugins do LunarVim..."
	@docker run --rm \
		-v lvim-data:/home/dev/.local/share \
		-v lvim-cache:/home/dev/.cache \
		-v lvim-state:/home/dev/.local/state \
		-v $(CURDIR)/config/config.lua:/home/dev/.config/lvim/config.lua \
		$(IMAGE) lvim --headless -c "LvimUpdate" -c "qa"
	@echo "Atualizando parsers Treesitter..."
	@docker run --rm \
		-v lvim-data:/home/dev/.local/share \
		-v lvim-cache:/home/dev/.cache \
		-v lvim-state:/home/dev/.local/state \
		-v $(CURDIR)/config/config.lua:/home/dev/.config/lvim/config.lua \
		$(IMAGE) lvim --headless \
		-c "TSUpdateSync" \
		-c "qa"
	@echo "Atualização concluída."

shell: ## Abre um shell dentro do container
	@PROJECT_DIR="$(PROJECT_DIR)" $(COMPOSE) run --rm --entrypoint /bin/bash lunarvim

down: ## Encerra os serviços
	@$(COMPOSE) down

logs: ## Exibe os logs do último build
	@cat build.log

clean: ## Remove a imagem e os containers do projeto
	@$(COMPOSE) down
	@docker image rm $(IMAGE) 2>/dev/null || true
	@echo "Limpeza concluída."

install: ## Instala o comando 'lvim' globalmente (~/.local/bin/lvim)
	@mkdir -p ~/.local/bin
	@cp scripts/lvim.sh ~/.local/bin/lvim
	@chmod +x ~/.local/bin/lvim
	@echo "Comando 'lvim' instalado em ~/.local/bin/lvim"
	@echo "Certifique-se de que ~/.local/bin está no seu PATH."

install-fonts: ## Instala as Hack Nerd Fonts no sistema host
	@echo "Instalando Hack Nerd Fonts..."
	@mkdir -p ~/.local/share/fonts
	@cp fonts/HackNerdFont*.ttf ~/.local/share/fonts/
	@cp fonts/HackNerdFontMono*.ttf ~/.local/share/fonts/
	@cp fonts/HackNerdFontPropo*.ttf ~/.local/share/fonts/
	@fc-cache -fv ~/.local/share/fonts > /dev/null
	@echo "Fontes instaladas. Reinicie seu terminal e configure a fonte 'Hack Nerd Font'."

# ======================
# ======= PERFIS =======
# ======================

profile-build: ## Constrói um perfil de desenvolvimento. Uso: make profile-build PROFILE=python
	@[ -n "$(PROFILE)" ] || (echo "Erro: informe o perfil. Ex: make profile-build PROFILE=python" && exit 1)
	@[ -d "profiles/$(PROFILE)" ] || (echo "Erro: perfil '$(PROFILE)' não encontrado em profiles/" && exit 1)
	@echo "Construindo perfil: $(PROFILE)..."
	@docker build \
		-f profiles/$(PROFILE)/Dockerfile \
		-t $(IMAGE):$(PROFILE) \
		. 2>&1 | tee build.log
	@echo "Imagem $(IMAGE):$(PROFILE) pronta."

profile-rebuild: ## Reconstrói um perfil sem cache. Uso: make profile-rebuild PROFILE=python
	@[ -n "$(PROFILE)" ] || (echo "Erro: informe o perfil. Ex: make profile-rebuild PROFILE=python" && exit 1)
	@[ -d "profiles/$(PROFILE)" ] || (echo "Erro: perfil '$(PROFILE)' não encontrado em profiles/" && exit 1)
	@echo "Reconstruindo perfil: $(PROFILE) (sem cache)..."
	@docker build --no-cache \
		-f profiles/$(PROFILE)/Dockerfile \
		-t $(IMAGE):$(PROFILE) \
		. 2>&1 | tee build.log

uninstall: ## Remove o comando 'lvim' instalado globalmente
	@rm -f ~/.local/bin/lvim
	@echo "Comando 'lvim' removido."