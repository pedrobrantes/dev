# Dual-Host Deployment Runbook

Portuguese version: [DEPLOY.pt-BR.md](./DEPLOY.pt-BR.md)

| Host | URL | Security Headers | Role |
| --- | --- | --- | --- |
| Cloudflare Pages | `https://<project>.pages.dev` + custom domain | Full HTTP headers via `site/_headers` | Primary production host |
| GitHub Pages | `https://<owner>.github.io/<repo>/` | `<meta>` CSP in `site/index.html` | Mirror (do NOT add `site/CNAME`) |

## Order of Operations

1. Push the public repository and enable **GitHub Actions** as the GitHub Pages source (`pages-mirror.yml`).
2. Keep all asset paths relative (`./...`) so the GitHub Pages `/<repo>/` subpath works without rewriting.
3. Connect the repository to Cloudflare Pages (output directory: `site`, build command: empty).
4. **Claim the custom domain on the host BEFORE opening any external DNS PR** (prevents subdomain takeover).
5. Enable **Private vulnerability reporting** under repository **Security** settings.
6. Only add `.github/FUNDING.yml` after activating a real funding profile.
