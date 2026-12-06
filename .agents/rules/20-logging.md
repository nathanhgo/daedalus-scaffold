# Continuidade entre sessões

Sessões de IA não mantêm memória própria entre si. O contexto do projeto sobrevive pelo que está registrado em `specs/`.

1. **Ao concluir ou alterar código** (backend, frontend, scripts, config ou infra), adicione uma entrada no **topo** de `specs/logs.md` (mais recente primeiro):
   - Data (`YYYY-MM-DD`).
   - O que mudou e por quê, em 1 ou 2 frases técnicas diretas.
   - Módulos/arquivos principais afetados.
   - O que o `git log` não mostra: beco sem saída evitado, armadilha encontrada, divergência conhecida.
2. **Ao avançar ou concluir item de `specs/mvp.md`**, atualize o checkbox (`[ ]` -> `[~]` ou `[x]`) na mesma tarefa em que o código foi escrito. Se ficar `[~]`, descreva ao lado o que falta e o bloqueio.
3. **Ao tomar decisão arquitetural real** (escolha de biblioteca, modelo de dados, contrato de API, descarte de alternativa), registre uma entrada curta em `specs/decisions.md` e atualize `specs/stack.md` se a stack mudar.
4. Edições apenas de documentação não exigem entrada em `specs/logs.md`.
