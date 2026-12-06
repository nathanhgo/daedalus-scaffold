# Execução multi-agente em paralelo (carregado sob demanda)

Use esta regra quando dois ou mais agentes (swarm, subagentes ou worktrees paralelos) trabalharem simultaneamente no código. Em trabalho sequencial ou troca simples entre ferramentas (`AGENTS.md` + `CLAUDE.md`), esta regra não se aplica.

1. **Isolamento obrigatório de workspace**: cada worker paralelo atua em sua própria branch ou `git worktree` (ou cópia isolada). Nunca coloque dois agentes editando a mesma árvore de trabalho ao mesmo tempo.
2. **Propriedade exclusiva de arquivos**: antes de iniciar, o coordenador atribui escopos disjuntos a cada worker (ex.: Worker A responsável apenas por `src/domain/`, Worker B apenas por `src/ui/`). Alterações fora do escopo exigem devolução ao coordenador.
3. **Escrita centralizada nos docs de estado**: workers paralelos **não editam** `specs/mvp.md`, `specs/logs.md` nem `specs/decisions.md` (para evitar conflitos de merge garantidos). Cada worker devolve seu resumo técnico (o que mudou, testes rodados, decisões e gotchas) ao coordenador.
4. **Rastreio de dono no `specs/mvp.md`**: enquanto houver tarefas em paralelo, o coordenador marca dono e branch inline no item correspondente:
   `- [~] <Feature> (owner: <worker> | branch: <branch>)`
5. **Integração e verificação pós-merge**: somente após integrar as branches na branch principal de trabalho, o coordenador roda a suíte completa de testes, lint e verificação guiada (`.agents/rules/10-workflow.md`) e então atualiza `specs/mvp.md`, `specs/logs.md` e `specs/decisions.md` em uma única passagem.
