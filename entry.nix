{
  inputs,
  lib,
  config,
  ...
}: {
  flake-file = {
    inputs = {
      import-tree.url = "github:denful/import-tree";
      flake-parts.url = "github:hercules-ci/flake-parts";
      agenix.url = "github:ryantm/agenix";
      nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

      # Keep flake-file available after the first generated flake.nix exists.
      flake-file.url = lib.mkDefault "github:denful/flake-file";

      home-manager = {
        url = "github:nix-community/home-manager";
        inputs.nixpkgs.follows = "nixpkgs";
      };
      tack.url = "github:manic-systems/tack";
    };
    tack.package = pkgs: inputs.tack.packages.${pkgs.stdenv.hostPlatform.system}.default;

    outputs = "inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } ./entry.nix";
  };

  imports = [
    inputs.flake-parts.flakeModules.modules
    inputs.flake-file.flakeModules.tack
    #inputs.flake-file.flakeModules.default
    (inputs.import-tree [./system ./nvim ./packages])
  ];

  systems = ["x86_64-linux" "aarch64-linux"];

  perSystem = {pkgs, ...}: {
    packages.write-tack =
      config.flake-file.apps.write-tack pkgs;
  
    packages.write-lock =
      config.flake-file.apps.write-lock pkgs;
  };
}
