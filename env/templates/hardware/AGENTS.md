# Project Agent Rules (Physical Engineering & Hardware)

## Stack
- Python (`uv`) for parametric CAD/BIM generation, simulation scripting, and automated verification, with native C++/OpenGL libraries (`libGL`, `glib`, `zlib`), `ruff`, `shellcheck`, `jq`, and `pytest`.
- Uncomment domain toolchains (`openscad`, `kicad`, `iverilog`, `verilator`, `yosys`, `openocd`, `rtl-sdr`) in `devenv.nix` as needed.
- Environment managed declaratively via `devenv.nix` (`direnv allow`).

## Folder Map
- `cad/` — parametric CAD/BIM sources (CadQuery, OpenSCAD, IfcOpenShell)
- `eda/` — schematics, PCB layouts, HDL sources, and constraints
- `firmware/` — embedded MCU/DSP/FPGA firmware sources
- `sim/` — physics, thermal, FEA, SPICE, or robotics sim-to-real verification harnesses
- `bom/bom.csv` — Bill of Materials with MPNs, unit specs, and tolerances
- `tests/` — geometry, ERC/DRC/BOM validation, and testbench assertions (`pytest`)
- `docs/adr/` — Architecture Decision Records explaining hardware trade-offs
- `docs/bench-tests.md` — physical bench verification targets and measured results

## Standardized Verification Commands
Always run `check` before concluding any code change:
- `fmt` — run `ruff format .`
- `lint` — run `ruff check .` and `shellcheck` on `*.sh`
- `test` — run `uv run pytest`
- `check` — run `fmt && lint && test`

## Hardware & Safety Rules
- **Source over exports:** version parametric scripts, schematics, and HDL/netlists; regenerate STLs, STEPs, Gerbers, GDS, and firmware binaries deterministically (`build/` / `dist/` / `out/`).
- Declare explicit physical units (`mm`, `V`, `A`, `Hz`, `N`, `C`) and manufacturing tolerances in code, specs, and `bom/bom.csv`.
- Run automated geometry/ERC/DRC/BOM checks and tag hardware revisions before fabrication or assembly orders.
- **Live hardware safety:** for OBD-II/CAN, power electronics, RF transmission, or robotics actuation, start read-only and require documented safety bounds plus a physical kill-switch or safe rollback before writing commands or energizing actuators.
- Keep durable context in `AGENTS.md`, `PROGRESS.md`, and `HANDOFF.md` (for `agy` <-> `opencode` handoffs).
