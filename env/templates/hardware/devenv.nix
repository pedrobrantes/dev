{ pkgs, ... }:

{
  languages.python = {
    enable = true;
    uv.enable = true;
    manylinux.enable = pkgs.stdenv.isLinux;
  };

  packages = [
    pkgs.stdenv.cc.cc.lib
    pkgs.zlib
    pkgs.libGL
    pkgs.glib
    pkgs.ruff
    pkgs.shellcheck
    pkgs.jq
    # Opt-in domain toolchains (uncomment as needed):
    # CAD / Mechanical: pkgs.openscad
    # EDA / PCB / HDL:  pkgs.kicad pkgs.iverilog pkgs.verilator pkgs.yosys
    # Embedded / RF:    pkgs.openocd pkgs.rtl-sdr
  ];

  scripts = {
    fmt.exec = "ruff format .";
    lint.exec = ''
      ruff check .
      mapfile -t files < <(find . -type d \( -name .git -o -name .devenv -o -name .venv -o -name build -o -name dist -o -name out \) -prune -o -type f -name '*.sh' -print)
      if [ ''${#files[@]} -gt 0 ]; then
        shellcheck "''${files[@]}"
      fi
    '';
    test.exec = "uv run pytest";
    check.exec = "fmt && lint && test";
  };

  git-hooks.excludes = [ ".devenv" ];
  git-hooks.hooks = {
    check-added-large-files.enable = true;
    detect-private-keys.enable = true;
    end-of-file-fixer.enable = true;
    trim-trailing-whitespace.enable = true;
    ruff.enable = true;
    ruff-format.enable = true;
    shellcheck.enable = true;
  };

  enterShell = ''
    python --version
    uv --version
  '';
}
