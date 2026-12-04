{ pkgs, lib, config, inputs, ... }:

let
  pythonVersion = lib.fileContents ./.python-version;
in
{
  cachix.enable = false;
  languages.python = {
    enable = true;
    package = pkgs."python${lib.versions.major pythonVersion}${lib.versions.minor pythonVersion}";
    venv = {
      enable = true;
    };
    uv.enable = true;
    uv.sync.enable = true;
  };
  packages = with pkgs; [
    gnumake
    libffi
    pkg-config
  ];
  env.DJANGO_DEBUG = "1";

  processes.web.exec = "make dev";

  enterShell = ''
    git submodule update --init
    uv sync --quiet
  '';
}
