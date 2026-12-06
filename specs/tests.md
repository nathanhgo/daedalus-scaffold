# Estrategia de Testes: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Preenchido junto com `specs/stack.md` na Fase 0 e mantido atualizado sempre que a stack de testes evoluir.

## 1. Tipos de teste adotados

- [ ] Unitarios (regras de dominio puras, sem I/O)
- [ ] Integracao (banco, rotas/API, fila, storage)
- [ ] Ponta a ponta / E2E (navegador ou CLI completo)
- [ ] Smoke test / verificacao guiada manual (`specs/mvp.md`)

## 2. Comandos que definem "pronto"

- Suite principal: `<comando>`
- Suite rapida (unitarios durante TDD): `<comando>`
- Lint / format / typecheck: `<comando>`
- Cobertura minima (se aplicavel): `<alvo ou N/A>`

## 3. Convencoes de organizacao e fixtures

- Onde os testes vivem:
- Padrao de nomenclatura de arquivos de teste:
- O que usa dados reais vs. mocks/fakes (regra geral: isole dominio puro sem mocks; mocke apenas fronteiras externas como HTTP pago ou relogio):

## 4. Cenarios criticos obrigatorios

Liste fluxos que nunca podem regredir:

1.
2.
