# Continuidade entre sessoes

Sessoes de IA nao mantem memoria propria entre si. O contexto do projeto sobrevive pelo que esta registrado em `specs/`.

1. **Ao concluir ou alterar codigo** (backend, frontend, scripts, config ou infra), adicione uma entrada no **topo** de `specs/logs.md` (mais recente primeiro):
   - Data (`YYYY-MM-DD`).
   - O que mudou e por que, em 1 ou 2 frases tecnicas diretas.
   - Modulos/arquivos principais afetados.
   - O que o `git log` nao mostra: beco sem saida evitado, armadilha encontrada, divergencia conhecida.
2. **Ao avancar ou concluir item de `specs/mvp.md`**, atualize o checkbox (`[ ]` -> `[~]` ou `[x]`) na mesma tarefa em que o codigo foi escrito. Se ficar `[~]`, descreva ao lado o que falta e o bloqueio.
3. **Ao tomar decisao arquitetural real** (escolha de biblioteca, modelo de dados, contrato de API, descarte de alternativa), registre uma entrada curta em `specs/decisions.md` e atualize `specs/stack.md` se a stack mudar.
4. Edicoes apenas de documentacao nao exigem entrada em `specs/logs.md`.
