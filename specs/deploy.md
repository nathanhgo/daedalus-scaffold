# Deploy e Producao: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Roteiro objetivo para colocar o sistema no ar e conferir saude apos o deploy.

## 1. Alvo de hospedagem

- [ ] Estatico (GitHub Pages, Cloudflare Pages, Netlify, Vercel)
- [ ] Container / VPS (Docker, Coolify, Easypanel, Fly.io, Render)
- [ ] Serverless / PaaS
- [ ] Uso exclusivamente local (sem deploy remoto)
- Plataforma escolhida e URL prevista:

## 2. Variaveis de ambiente em producao

Consulte `.env.example` e liste apenas os nomes e onde configurar (nunca coloque valores secretos aqui):

- `NOME_VAR`: obrigatoria em producao? `[ ] Sim  [ ] Nao`

## 3. Passo a passo de build e publicacao

1.
2.
3.

## 4. Checklist pos-deploy

- [ ] CI (`secrets-scan` + testes + lint) verde na branch principal
- [ ] Healthcheck / pagina principal responde sem erro no console
- [ ] Fluxo critico validado em producao
- [ ] Plano de rollback conhecido (`<como reverter em caso de falha>`)
