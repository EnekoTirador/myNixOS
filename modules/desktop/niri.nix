# Niri envuelto con su config (nix-wrapper-modules).
# Se construye dentro del módulo de NixOS para que cada host pueda poner
# sus monitores en my.niri.outputs; el resto sale de _niri-settings.nix.
{ self, inputs, ... }: {
  flake.nixosModules.niri = { config, pkgs, lib, ... }:
    let
      myPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
      settings = import ./_niri-settings.nix {
        inherit pkgs lib;
        noctalia = lib.getExe myPkgs.myNoctalia;
        shots = {
          full = myPkgs.screenshot-full;
          area = myPkgs.screenshot-area;
          annotate = myPkgs.screenshot-annotate;
        };
      };
    in {
      programs.niri = {
        enable = true;
        package = inputs.wrapper-modules.wrappers.niri.wrap {
          inherit pkgs;
          settings = settings // { outputs = config.my.niri.outputs; };
        };
      };
    };
}
