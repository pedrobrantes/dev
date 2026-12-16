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
    pkgs.duckdb
    pkgs.ruff
    pkgs.sqlfluff
    pkgs.visidata
    pkgs.jq
  ];

  scripts = {
    fmt.exec = ''
      ruff format .
      mapfile -t files < <(find . -type d \( -name .git -o -name .devenv -o -name .venv -o -name target -o -name dbt_packages \) -prune -o -type f -name '*.sql' -print)
      if [ ''${#files[@]} -gt 0 ]; then
        sqlfluff fix "''${files[@]}"
      fi
    '';
    lint.exec = ''
      ruff check .
      mapfile -t files < <(find . -type d \( -name .git -o -name .devenv -o -name .venv -o -name target -o -name dbt_packages \) -prune -o -type f -name '*.sql' -print)
      if [ ''${#files[@]} -gt 0 ]; then
        sqlfluff lint "''${files[@]}"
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
  };

  enterShell = ''
    python --version
    uv --version
    duckdb --version
    sqlfluff --version
  '';
}
