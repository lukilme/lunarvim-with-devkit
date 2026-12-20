# LunarVim DevKit

LunarVim containerizado com Docker. Sem instalar Neovim, Node ou Cargo no host.

## Requisitos

- Docker
- `~/.local/bin` no PATH

## Setup inicial

```bash
make build              # constrói a imagem base
make init               # cria volumes Docker e estrutura de pastas
make install            # instala o comando 'lvim' em ~/.local/bin
make install-fonts      # instala Hack Nerd Font no sistema host
```

> Após `install-fonts`, configure a fonte **Hack Nerd Font Mono** no seu terminal.

## Uso

```bash
lvim                          # abre o diretório atual
lvim ~/projetos/meu-projeto   # abre um projeto específico
```

### Com perfil de desenvolvimento

```bash
make profile-build PROFILE=python          # constrói o perfil (uma vez)
lvim ~/projetos/meu-projeto --profile python
```

## Manutenção

```bash
make update                        # atualiza plugins e parsers (sem rebuild)
make rebuild                       # reconstrói a imagem base do zero
make profile-rebuild PROFILE=python  # reconstrói um perfil do zero
```

## Perfis disponíveis

| Perfil | LSP | Formatadores | Linter | Debug |
|--------|-----|-------------|--------|-------|
| default | — | — | — | — |
| python | pyright | black, isort | flake8 | debugpy |

## Referência de comandos

```bash
make help          # lista todos os comandos disponíveis
make shell         # abre bash dentro do container (diagnóstico)
make logs          # exibe o log do último build
make clean         # remove imagem e containers
make uninstall     # remove o comando 'lvim' do sistema
```
