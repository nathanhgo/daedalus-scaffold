# Daedalus Scaffold

Estrutura inicial (scaffold) agnóstica de linguagem e ferramenta para desenvolvimento iterativo orientado a especificação viva (Spec-Driven Development) com agentes de IA. Projetada para funcionar nativamente no Antigravity, Claude Code, Codex, Cursor e OpenCode sem depender de serviços externos.

Página do projeto: https://nathanhgo.github.io/daedalus-scaffold/

## Por que usar em vez de um repositório vazio

- **Especificação viva e sob demanda (sem cascata)**: 12 formulários Markdown em `specs/` (com status `rascunho`, `em preenchimento` e `confirmado`), preenchidos aos poucos conforme o projeto avança, offline ou via entrevista com o agente.
- **Menos gasto de tokens e menos retrabalho**: o agente consulta apenas o documento exigido para a tarefa atual, seguindo a tabela de gatilhos de `AGENTS.md`.
- **Fim da alucinação de stack**: `specs/stack.md` separa o que está implementado hoje (`Real`), o que está planejado (`Aspiracional`) e o que foi explicitamente descartado.
- **Continuidade real entre sessões e ferramentas**: `specs/mvp.md` funciona como único ledger de status, enquanto `specs/decisions.md` e `specs/logs.md` preservam decisões e armadilhas quando você troca de chat ou de agente.
- **Agnóstico de IA e pronto para multi-agente**: `AGENTS.md` e `.agents/` atendem o padrão aberto; `CLAUDE.md` aponta para `@AGENTS.md` em uma linha para compatibilidade nativa com Claude Code. Inclui regra dedicada (`.agents/rules/30-multi-agent.md`) para execução paralela em `git worktree` com escrita centralizada de estado, evitando conflitos de merge.
- **Iterativo (Just-in-Time), não cascata**: você não preenche 12 documentos antes de codar. Na Onda 1 fecha apenas o essencial (`idea.md`, `stack.md` e Fase 0 + Fase 1 em fatia vertical no `mvp.md`); o restante evolui sob demanda por fase, com espaço explícito para spikes descartáveis.
- **Tasks do editor prontas na Fase 0**: `.vscode/tasks.json` é preenchido desde a fundação com os comandos para subir backend, frontend, banco de dados, rodar testes, lint e migrações.
- **Travas de segurança e qualidade prontas**: `.gitignore` multi-stack, `.githooks/pre-commit` bloqueando `.env` e padrões de chaves antes do commit, e workflow de CI em `.github/workflows/ci.yml` com `gitleaks` CLI gratuito (funciona em contas pessoais e organizações).
- **Dois modos de uso**: versionar `specs/` e regras de agente junto com o projeto (padrão) ou isolar tudo no `.gitignore` para repositórios de clientes e equipes (`--private`).

## Benchmark real (teste A/B: RachaConta)

Em um experimento controlado com o mesmo modelo e o mesmo prompt funcional (construir um divisor de despesas completo em HTML, CSS e JS puros com cálculo em centavos, backup JSON e tema claro/escuro):

- **Testes automatizados**: `20` testes em `8` arquivos (`npm test` + `npm run lint`) com Daedalus vs `6` testes em `1` arquivo sem scaffold (`3,3x` mais cobertura).
- **Disciplina visual**: `0` cores hexadecimais hardcoded fora de `tokens.css` e `0` `box-shadow` decorativas com Daedalus vs `6` cores soltas e `7` `box-shadow` sem scaffold.
- **Modularização**: `src/app.js` enxuto (`273` linhas) + `5` módulos de domínio isolados vs `src/app.js` monolítico de `784` linhas sem scaffold.
- **Governança e segurança**: pre-commit hook ativo, CI configurado, `3` ADRs em `specs/decisions.md` e `specs/logs.md` preenchido vs nenhum hook, nenhum CI e nenhum histórico arquitetural sem scaffold.
- **Trade-off honesto**: a construção inicial com Daedalus levou `~5m49s` contra `~2m22s` sem scaffold (`~2,5x` mais tempo na primeira entrega devido às fases de especificação, Fase 0 e TDD), e testes unitários não substituem a inspeção visual no navegador (agora reforçada na verificação guiada de `.agents/rules/10-workflow.md`).

## Estrutura do repositório

```text
daedalus-scaffold/
├── AGENTS.md                        # fonte única always-on: identidade + mapa dos 12 docs
├── CLAUDE.md                        # 1 linha (@AGENTS.md) para Claude Code
├── README.md                        # guia do scaffold (substituído no init)
├── PROJECT_README.template.md       # modelo limpo de README para o seu produto
├── .gitignore                       # multi-stack (secrets, JS/TS, Python, Go/Rust, DBs)
├── .env.example                     # contrato de variáveis de ambiente
├── .vscode/
│   └── tasks.json                   # skeleton de tasks (servidor, frontend, banco, testes, migrate)
├── .githooks/
│   └── pre-commit                   # trava local contra .env e chaves privadas
├── .github/
│   └── workflows/
│       └── ci.yml                   # gitleaks CLI gratuito + placeholders de testes e lint
├── .agents/
│   ├── rules/
│   │   ├── 10-workflow.md           # TDD, Fase 0 e verificação guiada no navegador
│   │   ├── 20-logging.md            # atualização de mvp.md, logs.md e decisions.md
│   │   ├── 30-multi-agent.md        # execução paralela (worktrees e escrita centralizada)
│   │   └── 90-commits.md            # Conventional Commits e higiene de staging
│   └── skills/
│       └── README.md                # começa vazio de propósito
├── scripts/
│   └── init-scaffold.sh             # inicializa nome do projeto, hooks e modo (--private)
└── specs/
    ├── 00-kickoff.md                # ordem de preenchimento e prompt inicial
    ├── idea.md                      # problema, proposta, público, escopo e fora de escopo
    ├── stack.md                     # Real vs. Aspiracional + explicitamente descartadas
    ├── mvp.md                       # único status ledger ([ ] / [~] / [x]) + bloqueios
    ├── dev-setup.md                 # comandos locais, .vscode/tasks.json e troubleshooting
    ├── visual.md                    # anti-padrões anti-IA + paleta, tipografia, tom
    ├── questions.md                 # dúvidas abertas com default assumido
    ├── decisions.md                 # ADR-lite: data, decisão, porquê, o que descarta
    ├── tests.md                     # estratégia de testes e comando de "pronto"
    ├── glossary.md                  # linguagem de domínio compartilhada
    ├── roadmap.md                   # ideias pós-MVP sem poluir idea.md
    ├── deploy.md                    # setup de produção e variáveis obrigatórias
    └── logs.md                      # append-only para máquinas: gotchas e becos sem saída
```

## Como começar (2 minutos)

1. Crie um repositório novo clicando em **Use this template** no GitHub ou via CLI:

```bash
gh repo create meu-projeto --template nathanhgo/daedalus-scaffold --private --clone
cd meu-projeto
```

2. Execute o inicializador para configurar o nome do projeto, ativar `.githooks/pre-commit` e substituir este guia pelo `README.md` do seu produto:

```bash
./scripts/init-scaffold.sh "Meu Projeto"
```

Se for um repositório de cliente ou equipe onde você não quer versionar `AGENTS.md`, `CLAUDE.md`, `.agents/` e `specs/`, use a flag `--private`:

```bash
./scripts/init-scaffold.sh "Meu Projeto" --private
```

3. Preencha `specs/idea.md` (manualmente no estilo formulário ou peça ao seu agente para ler `specs/00-kickoff.md` e conduzir a entrevista inicial).

## Licença

MIT
