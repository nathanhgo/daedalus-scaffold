# Kickoff do Projeto: <Projeto>

> Guia rápido para começar um projeto com o Daedalus Scaffold de forma **iterativa** (não cascata).
> Você não precisa preencher os 12 arquivos antes de escrever a primeira linha de código: preencha só o essencial para não deixar a IA no escuro e complete o restante conforme o projeto avança.

## Como preencher os formulários

Todo arquivo de especificação em `specs/` tem no topo um campo `Status`:

- `rascunho`: modelo inicial ainda não utilizado (não bloqueia o início do projeto).
- `em preenchimento`: preenchido parcialmente pelo humano ou pela IA; ainda aguarda confirmação.
- `confirmado`: aprovado pelo humano; o agente pode usar como base de implementação.

Você pode preencher tudo na mão antes de chamar a IA, ou preencher apenas o essencial de `specs/idea.md` e pedir para o agente completar o restante por entrevista.

## Fluxo iterativo em 3 ondas (Just-in-Time, anti-cascata)

### Onda 1: Essencial antes do código (~5 minutos)

1. **`specs/idea.md`**: problema, proposta, público-alvo e o que está fora de escopo.
2. **`specs/stack.md`**: escolha inicial do que entra em `Real` e do que fica em `Aspiracional` ou `Descartado`.
3. **`specs/mvp.md`**: apenas a **Fase 0** (fundação) e a **Fase 1** desenhada como uma **fatia vertical** ponta a ponta (evite "Fase 1 = só backend, Fase 2 = só frontend").
4. **`AGENTS.md`**: preencha o resumo de 2 a 3 linhas no topo com a identidade do projeto.

### Onda 2: Fase 0 e entrada da primeira interface

- **`specs/dev-setup.md`**, **`specs/tests.md`** e **`.vscode/tasks.json`**: preenchidos com os comandos reais assim que a base do projeto existir.
- **`specs/visual.md`**: preenchido somente se o projeto tiver interface gráfica (ou marcado "Não se aplica" em CLIs e APIs puras).

### Onda 3: Sob demanda conforme o projeto cresce

- **`specs/questions.md`**: usado sempre que houver dúvidas em lote com defaults assumidos.
- **`specs/decisions.md`**: aberto quando surgir uma escolha arquitetural real que não deve ser reaberta depois.
- **`specs/glossary.md`**: aberto quando o domínio acumular entidades e estados próprios.
- **`specs/roadmap.md`**: casa para boas ideias adiadas durante as entregas.
- **`specs/deploy.md`**: preenchido quando o sistema for para publicação ou homologação.

## Quando fazer um spike antes de especificar

Se houver incerteza técnica alta (ex.: "esta API funciona do jeito que esperamos?" ou "essa biblioteca roda neste ambiente?"), faça primeiro um **spike** (protótipo rápido e descartável de 20 a 30 minutos) para validar a hipótese antes de congelar `specs/stack.md` e `specs/decisions.md`.

## Prompt inicial sugerido (se quiser que a IA conduza a Onda 1)

```text
Leia AGENTS.md, specs/00-kickoff.md e specs/idea.md.
Não escreva código de aplicação ainda.
Trabalhe em fluxo iterativo (Just-in-Time): com base no que já preenchi em specs/idea.md (ou me fazendo no máximo 5 perguntas rápidas por vez com recomendação), ajude a fechar apenas a Onda 1 (specs/idea.md, specs/stack.md, resumo em AGENTS.md e Fase 0 + Fase 1 em fatia vertical em specs/mvp.md). Deixe os demais arquivos para preencher sob demanda nas próximas ondas e me apresente o plano antes de iniciar a Fase 0.
```
