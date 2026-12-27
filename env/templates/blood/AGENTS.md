# Project Agent Rules (Blood)

## Stack
- Blood (`anomalyco/blood`, pinned via `github:grisetio/blood-nix` overlay) with `clang` and `lld`.
- Environment managed declaratively via `devenv.yaml` + `devenv.nix` (`direnv allow`).
- Note: Blood is pre-alpha; upstream warns that Blood's crypto and TLS packages are unaudited and not for production.

## Standardized Verification Commands
Always run `check` before concluding any code change:
- `test` — run `blood test`
- `lint` — run `blood lint`
- `check` — run `blood check && lint && test`
- `build` — run `blood build`

## Workflow & Safety
- Never commit secrets, `.env` files, or private keys (`git-hooks` enforces checks on commit).
- Keep durable context in `AGENTS.md`, `PROGRESS.md`, and `HANDOFF.md`.
