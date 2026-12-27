{ pkgs, ... }:

{
  packages = [
    pkgs.blood
    pkgs.clang
    pkgs.lld
    pkgs.git
    pkgs.curl
  ];

  env = {
    BLOOD_CC = "${pkgs.clang}/bin/clang";
  };

  scripts = {
    fmt.exec = "echo 'Check Blood formatter availability via blood --help'";
    lint.exec = "blood lint";
    test.exec = "blood test";
    check.exec = "blood check && lint && test";
    build.exec = "blood build";
  };

  git-hooks.excludes = [ ".devenv" ];
  git-hooks.hooks = {
    check-added-large-files.enable = true;
    detect-private-keys.enable = true;
    end-of-file-fixer.enable = true;
    trim-trailing-whitespace.enable = true;
  };

  enterShell = ''
    blood --version
    clang --version | head -n 1
  '';
}
