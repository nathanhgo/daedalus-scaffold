# Direcao Visual: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Se o projeto nao tiver interface grafica (ex.: CLI ou API pura), marque "Nao se aplica" na secao 1 e confirme o arquivo.

## 1. Aplicabilidade

- [ ] Possui interface grafica (web, desktop ou mobile)
- [ ] Nao se aplica (CLI, daemon ou API sem UI)

## 2. Restricoes fixas (o que NAO fazer)

Lista obrigatoria anti-vicios de UI gerada por IA sem revisao. Mantenha ou adapte com justificativa:

- [x] Proibido gradiente decorativo generico (roxo/azul) em fundos, cards ou botoes.
- [x] Proibido box-shadow difusa pesada; prefira borda fina (`1px`), contraste de superficie e espacamento.
- [x] Proibido cantos exageradamente arredondados (`pill` em tudo); defina raios consistentes.
- [x] Proibido card com barra colorida lateral decorativa ("stripe").
- [x] Proibido emoji no lugar de conteudo ou icone sem funcao clara.
- [x] Proibido secao generica de "3 cards identicos com icone + titulo + frase".
- [x] Proibido copy de marketing vago ("a melhor plataforma para...", "leve sua experiencia ao proximo nivel").
- [x] Proibido hardcode de cor, fonte ou espacamento fora do arquivo central de tokens.
- [x] Proibido metadado padrao esquecido (`<title>` generico, favicon padrao, Open Graph vazio).

## 3. Personalidade e referencias

- Palavras que definem a interface (ex.: editorial, tecnico, compacto, acolhedor):
- Densidade visual: `[ ] Compacta  [ ] Equilibrada  [ ] Espacosa`
- Tema: `[ ] Claro e escuro  [ ] Apenas claro  [ ] Apenas escuro`
- Referencias visuais concretas (links, projetos ou sistemas de design):

## 4. Paleta e tokens

Fonte unica no codigo (preencher caminho quando existir, ex.: `src/styles/tokens.css`): `_______________`

| Token | Funcao | Modo claro | Modo escuro |
|---|---|---|---|
| `bg` | Fundo principal da pagina | `#` | `#` |
| `surface` | Fundo de cards, modais e barras | `#` | `#` |
| `ink` | Texto principal | `#` | `#` |
| `muted` | Texto secundario e legendas | `#` | `#` |
| `line` | Bordas e divisores sutis | `#` | `#` |
| `accent` | Destaque principal e foco | `#` | `#` |
| `danger` | Erros e acoes destrutivas | `#` | `#` |
| `success` | Confirmacoes e estados saudaveis | `#` | `#` |

## 5. Tipografia

- Fonte de titulos / display:
- Fonte de texto corrido / UI:
- Fonte monoespacada (se houver):
- Estrategia de carregamento (self-hosted, system fonts ou CDN):

## 6. Identidade, logo e assets

- Estado do logo: `[ ] Nao definido  [ ] Placeholder  [ ] Definitivo`
- Onde os arquivos vivem no projeto:
- Regras para ilustracoes/imagens:

## 7. Tom de voz do texto na interface

- Tratamento ao usuario (direto/informal vs. formal):
- Exemplos de mensagens curtas de erro e sucesso no tom certo:
