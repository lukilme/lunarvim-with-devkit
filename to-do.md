# devkit

toolkit pessoal para melhorar o ambiente de desenvolvimento em servidores linux sem privilégios administrativos (root).

## 1. estrutura inicial
- [ ] criar estrutura do projeto em go
- [ ] implementar cli principal (`dev`)
- [ ] configurar gerenciamento de comandos
- [ ] criar sistema de configuração
- [ ] implementar instalação em `$home/.local/bin`
- [ ] criar comando `dev doctor`

## 2. system
- [ ] coletar informações do sistema
- [ ] identificar distribuição e kernel
- [ ] verificar arquitetura e recursos disponíveis
- [ ] consultar variáveis de ambiente
- [ ] identificar ferramentas instaladas

## 3. process
- [ ] listar processos do usuário
- [ ] exibir consumo de cpu e memória
- [ ] implementar visualização em tempo real
- [ ] consultar árvore de processos
- [ ] permitir encerramento de processos próprios

## 4. filesystem
- [ ] analisar uso de armazenamento
- [ ] listar arquivos e diretórios maiores
- [ ] identificar arquivos duplicados
- [ ] implementar busca por extensão
- [ ] implementar busca por data de modificação
- [ ] exibir permissões e propriedades

## 5. search
- [ ] busca recursiva de arquivos
- [ ] busca por conteúdo
- [ ] suporte a expressões regulares
- [ ] filtros por extensão
- [ ] exclusão de diretórios
- [ ] suporte a arquivos ocultos

## 6. network
- [ ] verificar conectividade
- [ ] consultar resolução dns
- [ ] testar disponibilidade de portas
- [ ] verificar latência
- [ ] consultar interfaces de rede disponíveis
- [ ] implementar diagnóstico de conexões

## 7. logs
- [ ] ler arquivos de log
- [ ] acompanhar alterações em tempo real
- [ ] filtrar por nível ou palavra-chave
- [ ] suportar expressões regulares
- [ ] implementar saída colorida

## 8. terminal
- [ ] implementar saída colorida
- [ ] detectar capacidades do terminal
- [ ] criar indicadores de progresso
- [ ] implementar tabelas e visualizações
- [ ] criar interface interativa (tui)

## 9. environment
- [ ] gerenciar variáveis de ambiente locais
- [ ] criar aliases e atalhos
- [ ] gerenciar configurações do shell
- [ ] identificar ferramentas disponíveis
- [ ] criar perfis de desenvolvimento

## 10. package manager
- [ ] baixar binários de releases oficiais
- [ ] verificar checksums
- [ ] extrair arquivos compactados
- [ ] instalar ferramentas no diretório pessoal
- [ ] controlar versões instaladas
- [ ] implementar atualização e remoção

## 11. transfer
- [ ] transferir arquivos via ssh
- [ ] suportar transferência http
- [ ] implementar progresso de transferência
- [ ] verificar integridade dos arquivos
- [ ] suportar transferência de diretórios

## 12. developer tools
- [ ] detectar ambientes e linguagens instalados
- [ ] criar atalhos para comandos frequentes
- [ ] gerenciar sessões de desenvolvimento
- [ ] implementar templates de projetos
- [ ] criar utilitários para git
- [ ] integrar docker cli, quando disponível

## 13. qualidade e manutenção
- [ ] implementar testes unitários
- [ ] criar testes de integração
- [ ] padronizar tratamento de erros
- [ ] implementar logs internos
- [ ] documentar comandos
- [ ] criar processo de build multiplataforma
- [ ] testar em ambientes sem root