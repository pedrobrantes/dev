# Diretrizes de Agentes do Projeto

Versao em ingles: [AGENTS.md](./AGENTS.md)

## Visao Geral

Descreva o objetivo do projeto, publico-alvo e arquitetura em 2-3 linhas.

## Mapa de Pastas

- `site/` - Assets estaticos, cabecalhos CSP estritos (`_headers`), `robots.txt`, `llms.txt` e `icons/ATTRIBUTION.md`.
- `docs/` - Runbook de deploy (`DEPLOY*.md`) e checklist de engenharia (`ENGINEERING_CHECKLIST*.md`).
- `.github/` - CI estatico, espelho GitHub Pages, Dependabot, CODEOWNERS e templates de Issue/PR.

## Regras de Engenharia

- Mantenha novos modulos curtos (`<100` linhas sempre que pratico) e faca Conventional Commits pequenos, atomicos e passo a passo, verificando cada etapa.
- Nao invente metricas, benchmarks, licencas, checksums ou URLs externas.
- Trate fatos ou capacidades nao verificadas como `unknown`, nunca como `no`.
- Mantenha CSP estrita (`default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:`) sem `style=` inline e sem CDNs externos em runtime.
- Downloads remotos devem falhar fechado com `curl --proto '=https' --tlsv1.2` e verificacao SHA-256 pinada via `sha256sum`.
- Mantenha docs primarias em ingles com pares `*.pt-BR.md` linkados. Sem emojis em Markdown.
- Verifique `HANDOFF.md`, `PROGRESS.md` e `git status` ao retomar o trabalho.
- Nunca afirme que checagens passaram sem executa-las.
