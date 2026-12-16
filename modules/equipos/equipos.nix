# Crea un nixosConfiguration por cada carpeta de modules/equipos/.
#   Añadir un PC = crear modules/equipos/<nombre>/ con su default.nix y hardware.nix
#   (o usar install.sh, que lo hace solo).
#   El nombre de la carpeta es el de `rebuild` / `nixos-rebuild --flake .#<nombre>`.
{ self, inputs, lib, ... }:
let
  nombres = lib.attrNames (lib.filterAttrs (_: tipo: tipo == "directory") (builtins.readDir ./.));
in {
  flake.nixosConfigurations = lib.genAttrs nombres (nombre:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        self.nixosModules."equipo-${nombre}"
        { my.flakeName = nombre; }
      ];
    });
}
