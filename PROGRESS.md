# Project Progress (`/home/brantes/.dev`)

## Current Status
- Active templates: 18 (`base`, `oss-launch`, `python`, `data`, `science`, `hardware`, `agentic`, `typescript`, `infra`, `rust`, `blood`, `node`, `go`, `android`, `c`, `postgres`, `r`, `javascript`).
- `data`, `science`, `hardware`, `blood`, and `oss-launch` ship tracked `.envrc` (`use devenv`), `devenv.yaml`, `AGENTS.md`, `PROGRESS.md`.

## Completed Milestones
- [x] Evolve `data` template with multi-dialect `.sqlfluff`, `devenv.yaml`, tracked `.envrc`, `data/MANIFEST.md`, and `docs/adr/` (`d48657a`).
- [x] Add `science` (Bio, Chemistry, Physics) and `hardware` (CAD/BIM, EDA/PCB, Firmware, Sim-to-Real, BOM) templates and register in `flake.nix` (`006a546`).
- [x] Update `README.md` (`nix flake init` usage + template selection matrix) and add `README.pt-BR.md` (`0c03218`).
- [x] Verify `git ls-files`, `nix flake show git+file:///home/brantes/.dev`, and `nix flake init` smoke tests for `data`, `science`, and `hardware`.
- [x] Fix `git-hooks.hooks.detect-private-key` to `detect-private-keys` across all 16 `devenv.nix` templates and docs to match upstream `git-hooks.nix`.
- [x] Add `blood` template (`blood-nix` overlay, `clang`, `lld`, tracked `.envrc`, `devenv.yaml`, `AGENTS.md`, `PROGRESS.md`) and register in `flake.nix`.
- [x] Add language-agnostic `oss-launch` template (bilingual governance docs, strict-CSP `_headers`, static/SVG/CSP CI, dual-host GH Pages mirror without `CNAME`, Dependabot, PR/Issue forms, and generic engineering checklist).

## Backlog / Open Items
- [ ] Migrate legacy untracked `.envrc` files in `env/templates/{agentic,base,infra,typescript}/` from `"sha256-..."` placeholders to tracked `use devenv` + `devenv.yaml`.
- [ ] Add `AGENTS.md`, `PROGRESS.md`, `devenv.yaml`, and tracked `.envrc` to older language templates (`python`, `rust`, `go`, `node`, `c`, `postgres`, `r`, `android`, `javascript`) as they are touched.
