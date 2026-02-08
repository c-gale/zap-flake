{
  description = "Flake for zap CLI binary";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      packages.${system}.zap = pkgs.stdenv.mkDerivation {
        pname = "zap";
        version = "0.6.28";

        nativeBuildInputs = [
          pkgs.autoPatchelfHook
          pkgs.unzip
        ];

        buildInputs = [
          pkgs.zlib
          pkgs.openssl_3
          pkgs.libgcc
        ];

        src = pkgs.fetchzip {
          url = "https://github.com/red-blox/zap/releases/download/v0.6.28/zap-0.6.28-linux-x86_64.zip";
          sha256 = "sha256-R4hyP7QlVK9BrK9UygjX668QLBO4X/1ZBzz7Cd3zJBI=";
          stripRoot = false;
        };

        installPhase = ''
          mkdir -p $out/bin
          cp $src/zap $out/bin/zap
          chmod +x $out/bin/zap
        '';
      };

      defaultPackage.${system} = self.packages.${system}.zap;
    };
}
