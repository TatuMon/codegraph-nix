{
  description = "Pre-indexed code knowledge graph";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    let
      supportedSystems = with flake-utils.lib.system; [
        aarch64-darwin
        x86_64-darwin
        aarch64-linux
        x86_64-linux
      ];
    in
    flake-utils.lib.eachSystem supportedSystems (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        codegraphTarget = with pkgs.stdenv.hostPlatform.node; "${platform}-${arch}";

        codegraph = pkgs.stdenv.mkDerivation rec {
          pname = "codegraph";
          version = "1.6.7";
          dontBuild = true;

          src = fetchTarball {
            url = "${meta.homepage}/releases/download/v${version}/${pname}-${codegraphTarget}.tar.gz";
            sha256 = "sha256:1sndl2qrdmgshvkdyqr4h2k9vhwaha7yah6a759knm84rhiqnc42";
          };

          installPhase = ''
            runHook preInstall

            mkdir -p $out/bin
            mkdir -p $out/lib

            cp -r $src/bin/* $out/bin/
            cp -r $src/lib/* $out/lib/
            cp -r $src/node $out/

            runHook postInstall
          '';

          meta = with pkgs.lib; {
            description = "Pre-indexed code knowledge graph";
            homepage = "https://github.com/colbymchenry/codegraph";
            license = licenses.mit;
            mainProgram = pname;
            platforms = supportedSystems;
          };
        };
      in
      {
        packages.default = codegraph;
        packages.codegraph = codegraph;

        apps.default = flake-utils.lib.mkApp {
          drv = codegraph;
        };
      }
    );
}
