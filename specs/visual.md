# Direção Visual: <Projeto>

Status: rascunho <!-- opções: rascunho | em preenchimento | confirmado -->

> Se o projeto não tiver interface gráfica (ex.: CLI ou API pura), marque "Não se aplica" na seção 1 e confirme o arquivo.

## 1. Aplicabilidade

- [ ] Possui interface gráfica (web, desktop ou mobile)
- [ ] Não se aplica (CLI, daemon ou API sem UI)

## 2. Restrições fixas (o que NÃO fazer)

Lista obrigatória anti-vícios de UI gerada por IA sem revisão. Mantenha ou adapte com justificativa:

- [x] Proibido gradiente decorativo genérico (roxo/azul) em fundos, cards ou botões.
- [x] Proibido `box-shadow` difusa pesada; prefira borda fina (`1px`), contraste de superfície e espaçamento.
- [x] Proibido cantos exageradamente arredondados (`pill` em tudo); defina raios consistentes.
- [x] Proibido card com barra colorida lateral decorativa ("stripe").
- [x] Proibido emoji no lugar de conteúdo ou ícone sem função clara.
- [x] Proibido seção genérica de "3 cards idênticos com ícone + título + frase".
- [x] Proibido copy de marketing vago ("a melhor plataforma para...", "leve sua experiência ao próximo nível").
- [x] Proibido hardcode de cor, fonte ou espaçamento fora do arquivo central de tokens.
- [x] Proibido metadado padrão esquecido (`<title>` genérico, favicon padrão, Open Graph vazio).
- [x] Garantir regra global `[hidden] { display: none !important; }` (ou equivalente) para evitar que botões ou modais ocultos vazem na interface por conflito com `display: flex`/`inline-flex`.

## 3. Personalidade e referências

- Palavras que definem a interface (ex.: editorial, técnico, compacto, acolhedor):
- Densidade visual: `[ ] Compacta  [ ] Equilibrada  [ ] Espaçosa`
- Tema: `[ ] Claro e escuro  [ ] Apenas claro  [ ] Apenas escuro`
- Referências visuais concretas (links, projetos ou sistemas de design):

## 4. Paleta e tokens

Fonte única no código (preencher caminho quando existir, ex.: `src/styles/tokens.css`): `_______________`

| Token | Função | Modo claro | Modo escuro |
|---|---|---|---|
| `bg` | Fundo principal da página | `#` | `#` |
| `surface` | Fundo de cards, modais e barras | `#` | `#` |
| `ink` | Texto principal | `#` | `#` |
| `muted` | Texto secundário e legendas | `#` | `#` |
| `line` | Bordas e divisores sutis | `#` | `#` |
| `accent` | Destaque principal e foco | `#` | `#` |
| `danger` | Erros e ações destrutivas | `#` | `#` |
| `success` | Confirmações e estados saudáveis | `#` | `#` |

## 5. Tipografia

- Fonte de títulos / display:
- Fonte de texto corrido / UI:
- Fonte monoespaçada (se houver):
- Estratégia de carregamento (self-hosted, system fonts ou CDN):

## 6. Identidade, logo e assets

- Estado do logo: `[ ] Não definido  [ ] Placeholder  [ ] Definitivo`
- Onde os arquivos vivem no projeto:
- Regras para ilustrações/imagens:

## 7. Tom de voz do texto na interface

- Tratamento ao usuário (direto/informal vs. formal) e obrigatoriedade de acentuação correta em PT-BR:
- Exemplos de mensagens curtas de erro e sucesso no tom certo:
