{
  description = "ocfweb";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        pythonVersion = pkgs.lib.fileContents ./.python-version;
        python =
          pkgs."python${pkgs.lib.versions.major pythonVersion}${pkgs.lib.versions.minor pythonVersion}";
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            python
            uv
          ];
        };
      }
    );
}
