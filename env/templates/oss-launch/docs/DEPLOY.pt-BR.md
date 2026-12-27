# Runbook de Deploy Dual-Host

Versao em ingles: [DEPLOY.md](./DEPLOY.md)

| Host | URL | Cabecalhos de Seguranca | Papel |
| --- | --- | --- | --- |
| Cloudflare Pages | `https://<projeto>.pages.dev` + dominio proprio | Headers HTTP completos via `site/_headers` | Host principal |
| GitHub Pages | `https://<owner>.github.io/<repo>/` | `<meta>` CSP em `site/index.html` | Espelho (NAO adicione `site/CNAME`) |

## Ordem Segura

1. Suba o repositorio publico e ative **GitHub Actions** como fonte do GitHub Pages (`pages-mirror.yml`).
2. Mantenha caminhos relativos (`./...`) para o subpath `/<repo>/` do GitHub Pages funcionar sem alteracoes.
3. Conecte o repositorio na Cloudflare Pages (output directory: `site`, build command: vazio).
4. **Reivindique o dominio customizado no host ANTES de abrir qualquer PR de DNS externo** (evita subdomain takeover).
5. Ative **Private vulnerability reporting** na aba **Security** do repositorio.
6. Adicione `.github/FUNDING.yml` apenas depois de ativar um perfil real de financiamento.
