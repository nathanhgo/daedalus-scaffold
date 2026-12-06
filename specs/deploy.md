# Deploy e Produção: <Projeto>

Status: rascunho <!-- opções: rascunho | em preenchimento | confirmado -->

> Roteiro objetivo para colocar o sistema no ar e conferir saúde após o deploy.

## 1. Alvo de hospedagem

- [ ] Estático (GitHub Pages, Cloudflare Pages, Netlify, Vercel)
- [ ] Container / VPS (Docker, Coolify, Easypanel, Fly.io, Render)
- [ ] Serverless / PaaS
- [ ] Uso exclusivamente local (sem deploy remoto)
- Plataforma escolhida e URL prevista:

## 2. Variáveis de ambiente em produção

Consulte `.env.example` e liste apenas os nomes e onde configurar (nunca coloque valores secretos aqui):

- `NOME_VAR`: obrigatória em produção? `[ ] Sim  [ ] Não`

## 3. Passo a passo de build e publicação

1.
2.
3.

## 4. Checklist pós-deploy

- [ ] CI (`secrets-scan` + testes + lint) verde na branch principal
- [ ] Healthcheck / página principal responde sem erro no console
- [ ] Fluxo crítico validado em produção
- [ ] Plano de rollback conhecido (`<como reverter em caso de falha>`)
