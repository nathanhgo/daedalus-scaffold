# Setup de Desenvolvimento: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Comandos exatos que funcionam nesta maquina e no ambiente de dev. Atualize assim que a Fase 0 subir.

## 1. Pre-requisitos

- Runtime / versoes necessarias:
- Servicos locais necessarios (banco, Redis, Docker, etc.):

## 2. Primeira instalacao

```bash
cp .env.example .env
git config core.hooksPath .githooks
# comando de instalacao de dependencias
```

## 3. Comandos do dia a dia

| Acao | Comando | Observacoes |
|---|---|---|
| Subir em desenvolvimento | `<comando>` | Porta padrao: `<porta>` |
| Rodar todos os testes | `<comando>` | |
| Rodar lint / format | `<comando>` | |
| Rodar typecheck / build | `<comando>` | |

## 4. Troubleshooting conhecido

Problemas recorrentes de ambiente local e como resolver:

- Problema: `<sintoma>` | Causa/solucao: `<correcao>`
