{ pkgs, ... }:

{
  languages.python = {
    enable = true;
    uv.enable = true;
    manylinux.enable = pkgs.stdenv.isLinux;
  };

  packages = [
    pkgs.stdenv.cc.cc.lib
    pkgs.gfortran.cc.lib
    pkgs.zlib
    pkgs.libGL
    pkgs.glib
    pkgs.duckdb
    pkgs.ruff
    pkgs.jq
  ];

  scripts = {
    fmt.exec = "ruff format .";
    lint.exec = "ruff check .";
    test.exec = "uv run pytest";
    reproduce.exec = ''
      if [ -f scripts/reproduce.sh ]; then
        bash scripts/reproduce.sh
      else
        echo "Create scripts/reproduce.sh for one-command end-to-end reproduction"
      fi
    '';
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
  };

  enterShell = ''
    python --version
    uv --version
    duckdb --version
  '';
}
