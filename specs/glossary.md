# Glossario do Dominio: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Define os nomes oficiais de entidades, estados e acoes do dominio.
> Evita que a sessao 12 invente um sinonimo no codigo ou na UI que contradiga a sessao 2.

## Termos canonicos

| Termo na UI (PT-BR) | Identificador no codigo (EN) | Significado exato | Nao confundir com |
|---|---|---|---|
| `<Ex.: Quadro>` | `<Board>` | `<Definicao objetiva>` | `<Ex.: Workspace / Painel>` |
| `<Ex.: Cartao>` | `<Card>` | `<Definicao objetiva>` | `<Ex.: Task / Item>` |

## Estados e ciclos de vida oficiais

- Entidade `<Nome>`: `estado_1` -> `estado_2` -> `estado_3`
