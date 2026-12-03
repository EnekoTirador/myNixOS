# Crea un nixosConfiguration por cada carpeta de modules/hosts/.
#   Añadir un PC = crear modules/hosts/<nombre>/ con su default.nix y hardware.nix.
#   El nombre de la carpeta es el de `rebuild` / `nixos-rebuild --flake .#<nombre>`.
{ self, inputs, lib, ... }:
let
  nombres = lib.attrNames (lib.filterAttrs (_: tipo: tipo == "directory") (builtins.readDir ./.));
in {
  flake.nixosConfigurations = lib.genAttrs nombres (nombre:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        self.nixosModules."host-${nombre}"
        { my.flakeName = nombre; }
      ];
    });
}
