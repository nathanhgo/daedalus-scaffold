# Stack: <Projeto>

Status: rascunho <!-- opções: rascunho | em preenchimento | confirmado -->

> Regra de ouro: este arquivo é a fonte única da verdade sobre o que existe no código hoje.
> Atualize a seção **Real** imediatamente sempre que adicionar, remover ou trocar uma tecnologia. Nunca trate um item **Aspiracional** como já instalado.

## 1. Real (o que existe e roda no código hoje)

Preencha apenas com o que já está configurado no repositório (na Fase 0, antes do primeiro scaffold, deixe explicitamente "nenhum código ainda"):

- Linguagem / runtime principal:
- Framework / bibliotecas core:
- Persistência / banco de dados:
- Testes:
- Lint / formatação:
- Build / empacotamento:
- Infra / hospedagem:

## 2. Aspiracional (planejado para fases futuras, ainda NÃO existe)

Tecnologias previstas em `specs/mvp.md` ou `specs/roadmap.md`, mas que ainda não foram instaladas nem configuradas:

- Item: (previsto para a Fase: )
- Item: (previsto para a Fase: )

## 3. Explicitamente descartadas (não propor novamente sem motivo novo)

Alternativas avaliadas e rejeitadas, para evitar que outra sessão reabra o mesmo debate:

| Tecnologia / Abordagem | Motivo do descarte | Data |
|---|---|---|
| `<exemplo>` | `<motivo objetivo>` | `YYYY-MM-DD` |

## 4. Variáveis de ambiente exigidas

Espelho resumido do `.env.example` (nunca coloque valores reais aqui):

- `NOME_VAR`: função e se é obrigatória em dev
