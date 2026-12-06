# Setup de Desenvolvimento: <Projeto>

Status: rascunho <!-- opções: rascunho | em preenchimento | confirmado -->

> Comandos exatos que funcionam nesta máquina e no ambiente de dev. Atualize assim que a Fase 0 subir e mantenha espelhado em `.vscode/tasks.json`.

## 1. Pré-requisitos

- Runtime / versões necessárias:
- Serviços locais necessários (banco, Redis, Docker, etc.):

## 2. Primeira instalação

```bash
cp .env.example .env
git config core.hooksPath .githooks
# comando de instalação de dependências
```

## 3. Comandos do dia a dia

| Ação | Comando | Observações |
|---|---|---|
| Subir servidor / backend | `<comando>` | Porta padrão: `<porta>` |
| Subir frontend (se separado) | `<comando>` | Porta padrão: `<porta>` |
| Subir banco / serviços locais | `<comando>` | Ex.: `docker compose up -d` |
| Rodar migrações (migrate) | `<comando>` | |
| Rodar todos os testes | `<comando>` | |
| Rodar lint / format | `<comando>` | |
| Rodar typecheck / build | `<comando>` | |

## 4. Tasks do editor (`.vscode/tasks.json`)

Na Fase 0, configure e mantenha atualizadas em `.vscode/tasks.json` tasks nomeadas para:

- Subir ambiente completo ou serviços separados (backend, frontend, banco de dados)
- Executar suíte de testes e linter
- Rodar migrações/seeds de banco de dados (quando houver persistência)

## 5. Troubleshooting conhecido

Problemas recorrentes de ambiente local e como resolver:

- Problema: `<sintoma>` | Causa/solução: `<correção>`
