{ pkgs, ... }:

{
  cachix.enable = false;

  packages = [
    pkgs.shellcheck
    pkgs.python3
    pkgs.nodejs
    pkgs.ripgrep
  ];

  scripts = {
    fmt.exec = "echo 'Configure project formatter in devenv.nix'";
    lint.exec = ''
      set -euo pipefail
      shopt -s globstar nullglob
      sh_files=(**/*.sh)
      if [ ''${#sh_files[@]} -gt 0 ]; then
        shellcheck "''${sh_files[@]}"
      fi
      if [ -d site ]; then
        for f in site/*.js; do
          node --check "$f"
        done
        if rg -n 'style=|style\s*:' site/*.html site/*.js 2>/dev/null; then
          echo "ERROR: inline style attribute/property breaks style-src 'self'"
          exit 1
        fi
        svg_files=(site/**/*.svg site/*.svg)
        if [ ''${#svg_files[@]} -gt 0 ]; then
          if rg -i '<script|foreignObject|javascript:|on[a-z]+=' "''${svg_files[@]}" 2>/dev/null; then
            echo "ERROR: unsafe construct found in SVG asset"
            exit 1
          fi
        fi
      fi
      echo "lint ok"
    '';
    test.exec = "echo 'Add project-specific tests in devenv.nix'";
    check.exec = "lint && test";
  };

  git-hooks.excludes = [ ".devenv" ];
  git-hooks.hooks = {
    check-added-large-files.enable = true;
    detect-private-keys.enable = true;
    end-of-file-fixer.enable = true;
    trim-trailing-whitespace.enable = true;
    shellcheck.enable = true;
  };
}
