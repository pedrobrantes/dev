# Project Agent Guidelines

Portuguese version: [AGENTS.pt-BR.md](./AGENTS.pt-BR.md)

## Overview

Describe the project goal, target audience, and architecture in 2-3 lines.

## Folder Map

- `site/` - Static web assets, strict-CSP headers (`_headers`), `robots.txt`, `llms.txt`, and `icons/ATTRIBUTION.md`.
- `docs/` - Deployment runbook (`DEPLOY*.md`) and engineering checklist (`ENGINEERING_CHECKLIST*.md`).
- `.github/` - Static CI, GitHub Pages mirror workflow, Dependabot, CODEOWNERS, and Issue/PR templates.

## Engineering Rules

- Keep new modules short (`<100` lines when practical) and make small, atomic, step-by-step Conventional Commits verified at each step.
- Do not fabricate metrics, benchmarks, licenses, checksums, or external URLs.
- Treat unknown facts or capabilities as `unknown`, never as `no`.
- Enforce strict CSP (`default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:`) with zero inline `style=` attributes and zero external runtime CDNs.
- Keep remote downloads fail-closed with `curl --proto '=https' --tlsv1.2` and pinned SHA-256 verification via `sha256sum`.
- Keep primary Markdown docs in English with linked `*.pt-BR.md` siblings. No emojis in Markdown docs.
- Check `HANDOFF.md`, `PROGRESS.md`, and `git status` before resuming work.
- Never claim checks passed without executing them.
