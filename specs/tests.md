# Estratégia de Testes: <Projeto>

Status: rascunho <!-- opções: rascunho | em preenchimento | confirmado -->

> Preenchido junto com `specs/stack.md` na Fase 0 e mantido atualizado sempre que a stack de testes evoluir.

## 1. Tipos de teste adotados

- [ ] Unitários (regras de domínio puras, sem I/O)
- [ ] Integração (banco, rotas/API, fila, storage)
- [ ] Ponta a ponta / E2E (navegador ou CLI completo)
- [ ] Smoke test / verificação guiada manual (`specs/mvp.md`)

## 2. Comandos que definem "pronto"

- Suíte principal: `<comando>`
- Suíte rápida (unitários durante TDD): `<comando>`
- Lint / format / typecheck: `<comando>`
- Cobertura mínima (se aplicável): `<alvo ou N/A>`

## 3. Convenções de organização e fixtures

- Onde os testes vivem:
- Padrão de nomenclatura de arquivos de teste:
- O que usa dados reais vs. mocks/fakes (regra geral: isole domínio puro sem mocks; mocke apenas fronteiras externas como HTTP pago ou relógio):

## 4. Cenários críticos obrigatórios

Liste fluxos que nunca podem regredir:

1.
2.
