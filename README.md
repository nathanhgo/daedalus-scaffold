# Daedalus Scaffold

Estrutura inicial (scaffold) agnostica de linguagem e ferramenta para desenvolvimento orientado a especificacao (Spec-Driven Development) com agentes de IA. Projetada para funcionar nativamente no Antigravity, Claude Code, Codex, Cursor e OpenCode sem depender de servicos externos.

Pagina do projeto: https://nathanhgo.github.io/daedalus-scaffold/

## Por que usar em vez de um repositorio vazio

- **Especificacao antes do codigo**: 12 documentos em `specs/` no formato de formulario Markdown estruturado (com status `rascunho`, `em preenchimento` e `confirmado`), preenchiveis manualmente offline ou via entrevista com o agente.
- **Menos gasto de tokens e menos retrabalho**: o agente consulta apenas o documento exigido para a tarefa atual, seguindo a tabela de gatilhos de `AGENTS.md`.
- **Fim da alucinacao de stack**: `specs/stack.md` separa o que esta implementado hoje (`Real`), o que esta planejado (`Aspiracional`) e o que foi explicitamente descartado.
- **Continuidade real entre sessoes e ferramentas**: `specs/mvp.md` funciona como unico ledger de status, enquanto `specs/decisions.md` e `specs/logs.md` preservam decisoes e armadilhas quando voce troca de chat ou de agente.
- **Agnostico de IA**: `AGENTS.md` e `.agents/` atendem o padrao aberto; `CLAUDE.md` aponta para `@AGENTS.md` em uma linha para compatibilidade nativa com Claude Code.
- **Travas de seguranca e qualidade prontas**: `.gitignore` multi-stack, `.githooks/pre-commit` bloqueando `.env` e padroes de chaves antes do commit, e workflow de CI em `.github/workflows/ci.yml` com `gitleaks`.
- **Dois modos de uso**: versionar `specs/` e regras de agente junto com o projeto (padrao) ou isolar tudo no `.gitignore` para repositorios de clientes e equipes (`--private`).

## Estrutura do repositorio

```text
daedalus-scaffold/
├── AGENTS.md                        # fonte unica always-on: identidade + mapa dos 12 docs
├── CLAUDE.md                        # 1 linha (@AGENTS.md) para Claude Code
├── README.md                        # guia do scaffold (substituido no init)
├── PROJECT_README.template.md       # modelo limpo de README para o seu produto
├── .gitignore                       # multi-stack (secrets, JS/TS, Python, Go/Rust, DBs)
├── .env.example                     # contrato de variaveis de ambiente
├── .githooks/
│   └── pre-commit                   # trava local contra .env e chaves privadas
├── .github/
│   └── workflows/
│       └── ci.yml                   # gitleaks ativo + placeholders de testes e lint
├── .agents/
│   ├── rules/
│   │   ├── 10-workflow.md           # TDD, Fase 0 e verificacao guiada por fase
│   │   ├── 20-logging.md            # atualizacao de mvp.md, logs.md e decisions.md
│   │   └── 90-commits.md            # Conventional Commits e higiene de staging
│   └── skills/
│       └── README.md                # comeca vazio de proposito
├── scripts/
│   └── init-scaffold.sh             # inicializa nome do projeto, hooks e modo (--private)
└── specs/
    ├── 00-kickoff.md                # ordem de preenchimento e prompt inicial
    ├── idea.md                      # problema, proposta, publico, escopo e fora de escopo
    ├── stack.md                     # Real vs. Aspiracional + explicitamente descartadas
    ├── mvp.md                       # unico status ledger ([ ] / [~] / [x]) + bloqueios
    ├── dev-setup.md                 # comandos locais, portas, env e troubleshooting
    ├── visual.md                    # anti-padroes anti-IA + paleta, tipografia, tom
    ├── questions.md                 # duvidas abertas com default assumido
    ├── decisions.md                 # ADR-lite: data, decisao, por que, o que descarta
    ├── tests.md                     # estrategia de testes e comando de "pronto"
    ├── glossary.md                  # linguagem de dominio compartilhada
    ├── roadmap.md                   # ideias pos-MVP sem poluir idea.md
    ├── deploy.md                    # setup de producao e variaveis obrigatorias
    └── logs.md                      # append-only para maquinas: gotchas e becos sem saida
```

## Como comecar (2 minutos)

1. Crie um repositorio novo clicando em **Use this template** no GitHub ou via CLI:

```bash
gh repo create meu-projeto --template nathanhgo/daedalus-scaffold --private --clone
cd meu-projeto
```

2. Execute o inicializador para configurar o nome do projeto, ativar `.githooks/pre-commit` e substituir este guia pelo `README.md` do seu produto:

```bash
./scripts/init-scaffold.sh "Meu Projeto"
```

Se for um repositorio de cliente ou equipe onde voce nao quer versionar `AGENTS.md`, `CLAUDE.md`, `.agents/` e `specs/`, use a flag `--private`:

```bash
./scripts/init-scaffold.sh "Meu Projeto" --private
```

3. Preencha `specs/idea.md` (manualmente no estilo formulario ou peca ao seu agente para ler `specs/00-kickoff.md` e conduzir a entrevista inicial).

## Licenca

MIT
