# <Projeto>

<Duas ou três frases: o que é este software, para quem ele existe e qual restrição central define o projeto.>

## Mapa dos documentos

Leia apenas o documento necessário para a tarefa atual. Nunca carregue todos os arquivos de `specs/` preventivamente. Na primeira sessão de um projeto novo, leia `specs/00-kickoff.md` primeiro.

| Quando | Leia |
|---|---|
| Primeira sessão ou dúvida sobre a ordem do fluxo | `specs/00-kickoff.md` |
| Antes de propor ou mudar escopo e requisitos | `specs/idea.md` |
| Antes de sugerir biblioteca, framework ou arquitetura | `specs/stack.md` (Real vs. Aspiracional + descartadas) |
| Antes de escolher a próxima tarefa ou checar status | `specs/mvp.md` (único status ledger) |
| Antes de subir o projeto ou rodar comandos locais | `specs/dev-setup.md` |
| Antes de mexer em UI, tema, tipografia ou copy | `specs/visual.md` |
| Quando houver decisões abertas para alinhar | `specs/questions.md` |
| Antes de reabrir uma escolha já tomada | `specs/decisions.md` |
| Antes de escrever, alterar ou rodar testes | `specs/tests.md` |
| Ao nomear entidades, rotas, tabelas ou termos de tela | `specs/glossary.md` |
| Para registrar ideias adiadas sem poluir o MVP | `specs/roadmap.md` |
| Antes de mexer em build de produção, CI ou deploy | `specs/deploy.md` |
| Ao terminar tarefa de código ou investigar histórico | `specs/logs.md` (becos sem saída e gotchas) |

## Convenções fixas

- **Idioma e acentuação**: código, identificadores, testes e mensagens de commit em inglês. Tudo que o usuário final lê (UI, mensagens de erro visíveis, documentação em `specs/`) em português do Brasil com acentuação correta.
- **Tasks do editor (`.vscode/tasks.json`)**: na Fase 0, popule `.vscode/tasks.json` com tasks para subir servidor/backend, frontend, banco de dados, rodar testes, lint e migrações conforme a stack, mantendo em sincronia com `specs/dev-setup.md`.
- **Tokens visuais**: nenhuma cor, espaçamento ou fonte hardcoded em componentes; use os tokens centralizados definidos em `specs/visual.md`.
- **Segredos**: nunca commite `.env`, senhas, tokens ou chaves privadas. `.env` é local; `.env.example` é o contrato.
- **Estado zero em regras**: nunca escreva estado volátil aqui (ex.: "ainda não existem testes"). Estado real mora apenas em `specs/stack.md` e `specs/mvp.md`.
- **Documentação isolada**: `specs/` não é código de produção; nenhum arquivo do aplicativo pode importar arquivos dessa pasta.
- **Especificação iterativa (Just-in-Time)**: `specs/` evolui em ondas conforme a necessidade real, nunca em cascata rígida.

## Regras sob demanda

- Fluxo de trabalho, TDD e verificação guiada por fase: `.agents/rules/10-workflow.md`
- Continuidade entre sessões (`mvp.md`, `logs.md`, `decisions.md`): `.agents/rules/20-logging.md`
- Execução multi-agente em paralelo (worktrees, ownership e merge de estado): `.agents/rules/30-multi-agent.md`
- Padrão de commits e travas de segurança: `.agents/rules/90-commits.md`

## Continuidade entre sessões

Ao concluir qualquer tarefa de código: (1) atualize o checkbox correspondente em `specs/mvp.md`, (2) acrescente uma entrada curta e técnica no topo de `specs/logs.md` com o que o `git log` não conta, e (3) registre decisões arquiteturais reais em `specs/decisions.md`.
