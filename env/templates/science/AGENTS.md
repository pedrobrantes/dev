# Project Agent Rules (Computational Science: Bio, Chemistry & Physics)

## Stack
- Python (`uv`) with native C/C++/Fortran/OpenGL shared libraries configured for scientific wheels (NumPy, SciPy, RDKit, OpenMM, PyTorch, JAX, Biopython, ASE, FEniCS).
- `duckdb` for local tabular/experiment analytics, `ruff`, `jq`, and `pytest`.
- Environment managed declaratively via `devenv.nix` (`direnv allow`).

## Folder Map
- `configs/` — experiment parameters, explicit physical units (SI), and fixed random seeds
- `data/raw/` — immutable reference structures, trajectories, or experimental inputs (untracked)
- `data/sample/` — tiny synthetic or public benchmark fixtures safe to commit for tests
- `data/MANIFEST.md` — FAIR provenance table (DOI/accession, license, units/frame, SHA-256)
- `src/` — domain simulation, feature extraction, and verification modules
- `tests/` — unit tests plus physical and mathematical invariant tests (`pytest`)
- `scripts/` — orchestration entrypoints (`reproduce.sh` for end-to-end reproduction)
- `docs/adr/` — Architecture Decision Records documenting model/solver assumptions
- `reports/` — curated tables, figures, and technical summaries

## Standardized Verification Commands
Always run `check` before concluding any code change:
- `fmt` — run `ruff format .`
- `lint` — run `ruff check .`
- `test` — run `uv run pytest`
- `reproduce` — run `scripts/reproduce.sh` when present
- `check` — run `fmt && lint && test`

## Scientific Rigor & Safety
- **AI proposes, deterministic physics verifies:** validate generative or surrogate predictions (co-folding, MLIPs, PINNs, neural operators) with deterministic checks (valency/stereochemistry, conservation laws, energy minimization, DFT/MD/FEM spot-checks, or known experimental controls).
- Declare explicit random seeds and physical units (SI or documented domain standard) in `configs/`.
- Keep `data/raw/` immutable and log provenance/checksums in `data/MANIFEST.md` (FAIR).
- Never commit secrets, raw datasets, checkpoints, trajectories, or large binary meshes (`git-hooks` enforces checks).
- Keep durable context in `AGENTS.md`, `PROGRESS.md`, and `HANDOFF.md` (for `agy` <-> `opencode` handoffs).
