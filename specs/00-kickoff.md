# Kickoff do Projeto: <Projeto>

> Guia rápido para começar um projeto com o Daedalus Scaffold. Você pode preencher os formulários de `specs/` manualmente (sem gastar tokens) ou pedir ao agente de IA para entrevistar você e preencher os documentos.

## Como preencher os formulários

Todo arquivo de especificação em `specs/` tem no topo um campo `Status`:

- `rascunho`: modelo inicial ainda não revisado.
- `em preenchimento`: preenchido parcialmente pelo humano ou pela IA; ainda aguarda confirmação.
- `confirmado`: aprovado pelo humano; o agente pode usar como base de implementação.

Você pode preencher tudo na mão antes de chamar a IA, ou preencher apenas o essencial de `specs/idea.md` e pedir para o agente completar o restante por entrevista.

## Ordem recomendada antes do código

1. **`specs/idea.md`**: problema, proposta, público-alvo e fora de escopo.
2. **`specs/questions.md`**: a IA registra dúvidas abertas (cada uma com o default que assumiria) e você responde em lote.
3. **`specs/stack.md`**: define o que é `Real` hoje, o que é `Aspiracional` e o que foi `Descartado`.
4. **`specs/visual.md`**: se houver interface, preenche identidade, paleta, tipografia e confirma a lista de anti-padrões.
5. **`specs/mvp.md`**: quebra o projeto em Fase 0 (infraestrutura) + fases incrementais com checkboxes `[ ]`.
6. **`specs/tests.md`**, **`specs/dev-setup.md`** e **`.vscode/tasks.json`**: definem comandos reais de execução, banco, migrações e testes.
7. **Atualize `AGENTS.md`**: preencha o resumo de 2 a 3 linhas no topo com a identidade final do projeto.
8. **Fase 0**: configure o esqueleto da aplicação, `.vscode/tasks.json`, linter, suíte de testes e CI antes de iniciar a Fase 1.

## Prompt inicial sugerido (se quiser que a IA conduza a entrevista)

```text
Leia AGENTS.md, specs/00-kickoff.md e specs/idea.md.
Não escreva código de aplicação ainda.
Com base no que já preenchi em specs/idea.md (se estiver vazio ou parcial, comece me perguntando), conduza uma entrevista curta comigo (no máximo 5 perguntas por vez, com a opção recomendada marcada), preencha specs/idea.md, specs/questions.md, specs/stack.md, specs/visual.md e specs/mvp.md com Status: em preenchimento, e me apresente para revisão antes de iniciar a Fase 0.
```
