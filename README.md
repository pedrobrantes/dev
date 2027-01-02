<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./assets/banner-light.svg" />
    <img src="./assets/banner-dark.svg" alt="dev — Agent-ready Nix flake &amp; devenv templates" width="100%" />
  </picture>
</p>

# Personal Development Environments

[Portugues (BR)](./README.pt-BR.md)

This repository contains my personal, agent-ready development templates using [devenv.sh](https://devenv.sh) and Nix Flakes.

Every modern template includes:
- **`devenv.nix`** with standardized verification scripts (`fmt`, `lint`, `test`, `check`) and security `git-hooks` (`detect-private-keys`, `check-added-large-files`, whitespace/EOF checks, plus language linters).
- **`AGENTS.md`** with stack rules, folder conventions, and verification commands for AI coding agents (`agy`, `opencode`, etc.).
- **`PROGRESS.md`** for durable cross-session state.
- **`.gitignore`** blocking `.env`, private keys, `.devenv/`, raw data, and build artifacts.

## Install locally

```bash
git clone 'https://github.com/pedrobrantes/dev.git' "${HOME}/.dev"
```

## Choosing a Template

| Domain / Goal | Template | Key Highlights |
| :--- | :--- | :--- |
| Data Analytics, AE, DE & DS | `data` | Python (`uv`), `duckdb`, `.sqlfluff` multi-dialect, `visidata`, `data/MANIFEST.md`, `docs/adr/` |
| Computational Science (Bio, Chemistry, Physics) | `science` | Python (`uv`) + native C/C++/Fortran/GL libs, `duckdb`, `reproduce`, FAIR `MANIFEST.md` |
| Physical Engineering & Hardware (CAD, PCB, Firmware, Sim-to-Real) | `hardware` | Python (`uv`) + native GL/C++ libs, opt-in CAD/EDA/HDL/RF tools, `bom/bom.csv`, `bench-tests.md` |
| AI Agents, MCP & LLM Apps | `agentic` | Python (`uv`), `ruff`, `pytest`, `.env.example`, offline mocks vs live `evals/` |
| Infrastructure & DevOps | `infra` | `opentofu`, `tflint`, `shellcheck`, `hadolint`, `sops` |
| Open-Source Launch & Governance | `oss-launch` | Language-agnostic `CONTRIBUTING`/`SECURITY`/`SPONSORING`, strict-CSP `_headers`, dual-host CI, engineering checklist |
| Software / Web / Systems | `python`, `typescript`, `go`, `rust`, `blood`, `c`, `node`, `javascript`, `android`, `postgres`, `r`, `base` | Language-specific toolchains and verification checks |

## Templates

- `base`: Minimal agent-ready workspace (ShellCheck + security `git-hooks`, no heavy compilers).
- `oss-launch`: Language-agnostic open-source launch kit (bilingual governance docs, `HANDOFF.md` auto-state block, strict-CSP `site/_headers`, static/SVG/CSP CI, GitHub Pages mirror without `CNAME`, Dependabot, Issue/PR forms, and generic engineering checklist).
- `python`: Python environment with `uv`, `ruff`, and `pytest`.
- `data`: Data Analytics, Engineering & Science environment (`uv`, `duckdb`, multi-dialect `.sqlfluff`, `ruff`, `visidata`, `jq`, `data/MANIFEST.md`, `docs/adr/`).
- `science`: Computational Science environment for Bio, Chemistry & Physics (`uv`, native C/C++/Fortran/OpenGL libraries, `duckdb`, `ruff`, `jq`, `reproduce` script, FAIR `data/MANIFEST.md`).
- `hardware`: Physical Engineering & Hardware environment (`uv`, native GL/C++ libraries, opt-in CAD/EDA/HDL/RF packages, `bom/bom.csv`, `docs/bench-tests.md`, `shellcheck`).
- `agentic`: AI Agents / MCP / LLM apps environment with Python (`uv`), `ruff`, `pytest`, `.env.example`, and `evals/`.
- `typescript`: TypeScript environment with Node.js, `bun`, and `biome`.
- `infra`: IaC & DevOps environment with `opentofu`, `tflint`, `shellcheck`, `hadolint`, and `sops`.
- `rust`: Rust environment with Cargo, `rustfmt`, `clippy`, `cargo-edit`, and `cargo-watch`.
- `blood`: Blood environment via `github:grisetio/blood-nix` overlay (`blood` 0.0.24, `clang`, `lld`, `git`, `curl`).
- `node`: Node.js LTS environment with NPM.
- `go`: Go development environment with `govet`, `gotest`, and `golangci-lint`.
- `android`: Android / Flutter development environment.
- `c`: C development environment with CMake, Ceedling, and `clang-tidy`.
- `postgres`: PostgreSQL + PostGIS development environment.
- `r`: R development environment with Radian.
- `javascript`: JavaScript environment with NPM auto-install.

## Usage

Initialize a new project using one of these Nix flake templates:

```bash
# Replace <template> with any template listed above
nix flake init -t github:pedrobrantes/dev#<template>
direnv allow
```

### Local Usage

If you are on the same machine where this repository is cloned:

```bash
nix flake init -t path:/home/brantes/.dev#<template>
direnv allow
```

Note: `data`, `science`, `hardware`, `blood`, and `oss-launch` ship `.envrc` and `devenv.yaml` out of the box. For older templates without `.envrc` / `devenv.yaml`, run `devenv init` or create `.envrc` with `use devenv` if `direnv` does not trigger automatically.
