{
  description = "Generate flake.nix devShells with claude-code";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages = rec {
          flakeme = pkgs.stdenvNoCC.mkDerivation {
            pname = "flakeme";
            version = "0.1.0";
            src = ./.;
            dontBuild = true;
            installPhase = ''
              mkdir -p $out/bin
              install -m755 flakeme $out/bin/flakeme
            '';
          };
          default = flakeme;
        };
      });
}
