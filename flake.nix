{
  description = "Maix's public Config";

  outputs = args @ {self, ...}: let
    inputs =
      (import ./.tack) {
        overrides = args.tackOverrides or {};
      }
      // {
        self =
          outputs
          // {
            inherit inputs;
            inherit (self) outPath;
          };
      };

    outputs = inputs.flake-parts.lib.mkFlake {inherit inputs;} ./entry.nix;
  in
    outputs;
}
