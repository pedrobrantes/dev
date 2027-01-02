<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./assets/banner-light.svg" />
    <img src="./assets/banner-dark.svg" alt="dev — Templates Nix flake e devenv prontos para agentes" width="100%" />
  </picture>
</p>

# Ambientes Pessoais de Desenvolvimento

[English](./README.md)

Este repositorio contem meus templates pessoais declarativos e prontos para agentes de IA usando [devenv.sh](https://devenv.sh) e Nix Flakes.

Os templates principais incluem:
- **`devenv.nix`** com scripts padronizados de verificacao (`fmt`, `lint`, `test`, `check`) e `git-hooks` de seguranca (`detect-private-keys`, `check-added-large-files`, verificacoes de fim de linha/espacos e linters da stack).
- **`AGENTS.md`** com regras da stack, mapa de pastas e comandos de verificacao para agentes (`agy`, `opencode`, etc.).
- **`PROGRESS.md`** para estado duravel entre sessoes.
- **`.gitignore`** bloqueando `.env`, chaves privadas, `.devenv/`, dados brutos e artefatos de build.

## Instalacao local

```bash
git clone 'https://github.com/pedrobrantes/dev.git' "${HOME}/.dev"
```

## Escolhendo um Template

| Dominio / Objetivo | Template | Destaques |
| :--- | :--- | :--- |
| Data Analytics, AE, DE e DS | `data` | Python (`uv`), `duckdb`, `.sqlfluff` multi-dialeto, `visidata`, `data/MANIFEST.md`, `docs/adr/` |
| Computacao Cientifica (Bio, Quimica, Fisica) | `science` | Python (`uv`) + libs nativas C/C++/Fortran/GL, `duckdb`, `reproduce`, `MANIFEST.md` FAIR |
| Engenharia Fisica e Hardware (CAD, PCB, Firmware, Sim-to-Real) | `hardware` | Python (`uv`) + libs nativas GL/C++, toolchains opcionais CAD/EDA/HDL/RF, `bom/bom.csv`, `bench-tests.md` |
| Agentes de IA, MCP e Apps LLM | `agentic` | Python (`uv`), `ruff`, `pytest`, `.env.example`, testes com mock vs `evals/` ao vivo |
| Infraestrutura e DevOps | `infra` | `opentofu`, `tflint`, `shellcheck`, `hadolint`, `sops` |
| Lancamento e Governanca Open Source | `oss-launch` | `CONTRIBUTING`/`SECURITY`/`SPONSORING` bilingues, `_headers` CSP estrita, CI dual-host, checklist generico |
| Software / Web / Sistemas | `python`, `typescript`, `go`, `rust`, `blood`, `c`, `node`, `javascript`, `android`, `postgres`, `r`, `base` | Toolchains e verificacoes especificas por linguagem |

## Templates

- `base`: Workspace minimo pronto para agentes (ShellCheck + `git-hooks` de seguranca, sem compiladores pesados).
- `oss-launch`: Kit agnostico de lancamento open source (docs bilingues de governanca, `HANDOFF.md` com bloco auto-state, `site/_headers` CSP estrita, CI estatico/SVG/CSP, espelho GitHub Pages sem `CNAME`, Dependabot, templates de Issue/PR e checklist generico de engenharia).
- `python`: Ambiente Python com `uv`, `ruff` e `pytest`.
- `data`: Ambiente para Data Analytics, Data Engineering e Data Science (`uv`, `duckdb`, `.sqlfluff` multi-dialeto, `ruff`, `visidata`, `jq`, `data/MANIFEST.md`, `docs/adr/`).
- `science`: Ambiente para Computacao Cientifica em Biologia, Quimica e Fisica (`uv`, bibliotecas nativas C/C++/Fortran/OpenGL, `duckdb`, `ruff`, `jq`, script `reproduce`, `data/MANIFEST.md` FAIR).
- `hardware`: Ambiente para Engenharia Fisica e Hardware (`uv`, bibliotecas nativas GL/C++, pacotes opcionais de CAD/EDA/HDL/RF comentados no `devenv.nix`, `bom/bom.csv`, `docs/bench-tests.md`, `shellcheck`).
- `agentic`: Ambiente para Agentes de IA / MCP / Apps LLM com Python (`uv`), `ruff`, `pytest`, `.env.example` e `evals/`.
- `typescript`: Ambiente TypeScript com Node.js, `bun` e `biome`.
- `infra`: Ambiente IaC e DevOps com `opentofu`, `tflint`, `shellcheck`, `hadolint` e `sops`.
- `rust`: Ambiente Rust com Cargo, `rustfmt`, `clippy`, `cargo-edit` e `cargo-watch`.
- `blood`: Ambiente Blood via overlay `github:grisetio/blood-nix` (`blood` 0.0.24, `clang`, `lld`, `git`, `curl`).
- `node`: Ambiente Node.js LTS com NPM.
- `go`: Ambiente Go com `govet`, `gotest` e `golangci-lint`.
- `android`: Ambiente Android / Flutter.
- `c`: Ambiente C com CMake, Ceedling e `clang-tidy`.
- `postgres`: Ambiente PostgreSQL + PostGIS.
- `r`: Ambiente R com Radian.
- `javascript`: Ambiente JavaScript com auto-install via NPM.

## Uso

Inicialize um novo projeto usando um dos templates do flake:

```bash
# Substitua <template> por qualquer template listado acima
nix flake init -t github:pedrobrantes/dev#<template>
direnv allow
```

### Uso local

Se voce estiver na mesma maquina onde este repositorio esta clonado:

```bash
nix flake init -t path:/home/brantes/.dev#<template>
direnv allow
```

Nota: `data`, `science`, `hardware`, `blood` e `oss-launch` ja trazem `.envrc` e `devenv.yaml` prontos. Para templates mais antigos sem `.envrc` / `devenv.yaml`, rode `devenv init` ou crie `.envrc` com `use devenv` caso o `direnv` nao ative automaticamente.
