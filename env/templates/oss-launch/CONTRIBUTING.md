# Contributing

Portuguese version: [CONTRIBUTING.pt-BR.md](./CONTRIBUTING.pt-BR.md)

Thank you for contributing.

## Workflow

1. Fork or branch from `main`.
2. Keep changes focused and commits short using Conventional Commits (`feat:`, `fix:`, `docs:`, `ci:`, `chore:`).
3. Verify all facts and metadata against primary sources. Leave uncertain claims marked `unknown`.
4. For third-party assets (icons, fonts, media), verify permissive licensing and record source + license in `site/icons/ATTRIBUTION.md`.
5. Run local checks before opening a pull request:

```sh
devenv shell -- check
```

## Documentation Rules

- Primary Markdown docs are written in English with paired `*.pt-BR.md` siblings linked at the top.
- Avoid emojis in Markdown documentation.
- Never claim checks passed without running them.
