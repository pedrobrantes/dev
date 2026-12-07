# Project Agent Rules (Data Analytics, Engineering & Science)

## Stack
- Python (`uv`), `duckdb`, `sqlfluff` (dialect and templater configured in `.sqlfluff`), `ruff`, `visidata`, `jq`.
- Add project-specific libraries (e.g. `polars`, `dbt-core`, `pandera`, `scikit-learn`) via `uv add`.
- Environment managed declaratively via `devenv.nix` (`direnv allow`).

## Folder Map
- `configs/` — pipeline parameters, schemas, and non-secret settings
- `data/raw/` — immutable raw datasets (never tracked in Git; never edit in place)
- `data/sample/` — tiny synthetic fixtures (`*.csv`, `*.json`) safe to commit for tests
- `data/MANIFEST.md` — dataset provenance, license, acquisition date, and SHA-256 checksums
- `src/` — reusable ingestion, transformation, modeling, and SQL/Python modules
- `tests/` — schema contracts, transformation invariants, and unit tests (`pytest`)
- `docs/adr/` — Architecture Decision Records explaining modeling and pipeline trade-offs
- `reports/` — curated analytical outputs, figures, or summary briefs

## Standardized Verification Commands
Always run `check` before concluding any code change:
- `fmt` — format Python (`ruff format`) and SQL (`sqlfluff fix`)
- `lint` — run static checks (`ruff check` and `sqlfluff lint`)
- `test` — run `uv run pytest`
- `check` — run `fmt && lint && test`

## Workflow & Safety
- Never commit secrets, `.env` files, private keys, or raw/PII datasets (`git-hooks` enforces secret/format checks).
- Record dataset provenance and checksums in `data/MANIFEST.md` whenever adding or updating sources.
- Validate SQL with `.sqlfluff` and enforce schema/data contracts in `tests/`.
- Document consequential architecture or metric decisions in `docs/adr/`.
- Keep durable context in `AGENTS.md`, `PROGRESS.md`, and `HANDOFF.md` (for `agy` <-> `opencode` handoffs).
