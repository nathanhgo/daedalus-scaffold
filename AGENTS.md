# <Projeto>

<Duas ou tres frases: o que e este software, para quem ele existe e qual restricao central define o projeto.>

## Mapa dos documentos

Leia apenas o documento necessario para a tarefa atual. Nunca carregue todos os arquivos de `specs/` preventivamente. Na primeira sessao de um projeto novo, leia `specs/00-kickoff.md` primeiro.

| Quando | Leia |
|---|---|
| Primeira sessao ou duvida sobre a ordem do fluxo | `specs/00-kickoff.md` |
| Antes de propor ou mudar escopo e requisitos | `specs/idea.md` |
| Antes de sugerir biblioteca, framework ou arquitetura | `specs/stack.md` (Real vs. Aspiracional + descartadas) |
| Antes de escolher a proxima tarefa ou checar status | `specs/mvp.md` (unico status ledger) |
| Antes de subir o projeto ou rodar comandos locais | `specs/dev-setup.md` |
| Antes de mexer em UI, tema, tipografia ou copy | `specs/visual.md` |
| Quando houver decisoes abertas para alinhar | `specs/questions.md` |
| Antes de reabrir uma escolha ja tomada | `specs/decisions.md` |
| Antes de escrever, alterar ou rodar testes | `specs/tests.md` |
| Ao nomear entidades, rotas, tabelas ou termos de tela | `specs/glossary.md` |
| Para registrar ideias adiadas sem poluir o MVP | `specs/roadmap.md` |
| Antes de mexer em build de producao, CI ou deploy | `specs/deploy.md` |
| Ao terminar tarefa de codigo ou investigar historico | `specs/logs.md` (becos sem saida e gotchas) |

## Convencoes fixas

- **Idioma**: codigo, identificadores, testes e mensagens de commit em ingles. Tudo que o usuario final le (UI, mensagens de erro visiveis, documentacao em `specs/`) em portugues do Brasil.
- **Tokens visuais**: nenhuma cor, espacamento ou fonte hardcoded em componentes; use os tokens centralizados definidos em `specs/visual.md`.
- **Segredos**: nunca commite `.env`, senhas, tokens ou chaves privadas. `.env` e local; `.env.example` e o contrato.
- **Estado zero em regras**: nunca escreva estado volátil aqui (ex.: "ainda nao existem testes"). Estado real mora apenas em `specs/stack.md` e `specs/mvp.md`.
- **Documentacao isolada**: `specs/` nao e codigo de producao; nenhum arquivo do aplicativo pode importar arquivos dessa pasta.

## Regras sob demanda

- Fluxo de trabalho, TDD e verificacao guiada por fase: `.agents/rules/10-workflow.md`
- Continuidade entre sessoes (`mvp.md`, `logs.md`, `decisions.md`): `.agents/rules/20-logging.md`
- Padrao de commits e travas de seguranca: `.agents/rules/90-commits.md`

## Continuidade entre sessoes

Ao concluir qualquer tarefa de codigo: (1) atualize o checkbox correspondente em `specs/mvp.md`, (2) acrescente uma entrada curta e tecnica no topo de `specs/logs.md` com o que o `git log` nao conta, e (3) registre decisoes arquiteturais reais em `specs/decisions.md`.
