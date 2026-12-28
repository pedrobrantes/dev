# Project Agent Rules (`/home/brantes/.dev`)

## Purpose & Architecture
- Declarative repository of agent-ready [devenv.sh](https://devenv.sh) development templates exposed via Nix Flakes (`flake.nix`).
- Every template lives in `env/templates/<name>/` and is registered under `outputs.templates.<name>` in `flake.nix`.
- Primary documentation is in English (`README.md`) with a linked Portuguese translation (`README.pt-BR.md`). Keep all Markdown files strictly text-only (no emojis).

## Folder Map
- `flake.nix` — Nix Flake entrypoint exposing all templates (`nix flake init -t github:pedrobrantes/dev#<template>`)
- `env/templates/<name>/` — self-contained template directories (`devenv.nix`, `.gitignore`, `AGENTS.md`, `PROGRESS.md`, domain scaffolds, and optional `devenv.yaml` + `.envrc`)
- `.gitignore` — ignores root `.devenv/`, `.direnv/`, and `.envrc` by default; explicitly un-ignores clean template `.envrc` files (`!env/templates/<name>/.envrc`)

## Template Conventions
- Nix Flakes only include Git-tracked files (`git+file://` / `github:`): always `git add` new template files and add `!env/templates/<name>/.envrc` to `.gitignore` whenever shipping a clean `.envrc` (`use devenv`).
- Do not stage legacy untracked `.envrc` files that still contain placeholder `"sha256-..."` hashes (`env/templates/{agentic,base,infra,typescript}/.envrc`) until migrated to clean `use devenv` + `devenv.yaml`.
- Every modern template must define standardized scripts (`fmt`, `lint`, `test`, `check`) and `git-hooks` (`check-added-large-files`, `detect-private-keys`, `end-of-file-fixer`, `trim-trailing-whitespace`) in `devenv.nix`.

## Engineering & Code Review Conventions
Cross-project defaults referenced by `~/.agents/AGENTS.md`:
- Keep new code modules/files short and cohesive (`<100` lines when practical) with focused, readable functions to simplify human code review.
- Work in small, atomic, step-by-step Conventional Commits — verify each step (check, lint, test) before committing rather than bundling unrelated changes into one large commit.

## Verification Commands
Run before concluding changes:
- `nix-instantiate --parse flake.nix env/templates/<name>/devenv.nix`
- `nix flake show git+file:///home/brantes/.dev`
- Smoke-test changed templates in `/tmp` with `nix flake init -t git+file:///home/brantes/.dev#<name>`, confirm expected hidden/tracked files (`.envrc`, `.gitignore`, `devenv.nix`, `AGENTS.md`, `PROGRESS.md`) are copied, then remove the `/tmp` directory.
