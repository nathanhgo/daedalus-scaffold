# Stack: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Regra de ouro: este arquivo e a fonte unica da verdade sobre o que existe no codigo hoje.
> Atualize a secao **Real** imediatamente sempre que adicionar, remover ou trocar uma tecnologia. Nunca trate um item **Aspiracional** como ja instalado.

## 1. Real (o que existe e roda no codigo hoje)

Preencha apenas com o que ja esta configurado no repositorio (na Fase 0, antes do primeiro scaffold, deixe explicitamente "nenhum codigo ainda"):

- Linguagem / runtime principal:
- Framework / bibliotecas core:
- Persistencia / banco de dados:
- Testes:
- Lint / formatacao:
- Build / empacotamento:
- Infra / hospedagem:

## 2. Aspiracional (planejado para fases futuras, ainda NAO existe)

Tecnologias previstas em `specs/mvp.md` ou `specs/roadmap.md`, mas que ainda nao foram instaladas nem configuradas:

- Item: (previsto para a Fase: )
- Item: (previsto para a Fase: )

## 3. Explicitamente descartadas (nao propor novamente sem motivo novo)

Alternativas avaliadas e rejeitadas, para evitar que outra sessao reabra o mesmo debate:

| Tecnologia / Abordagem | Motivo do descarte | Data |
|---|---|---|
| `<exemplo>` | `<motivo objetivo>` | `YYYY-MM-DD` |

## 4. Variaveis de ambiente exigidas

Espelho resumido do `.env.example` (nunca coloque valores reais aqui):

- `NOME_VAR`: funcao e se e obrigatoria em dev
