# Opciones propias (my.*). Cada host fija las suyas en su configuration.nix,
# así los módulos compartidos no tienen que adivinar en qué PC están.
{ ... }: {
  flake.nixosModules.options = { lib, ... }: {
    options.my = {
      user = lib.mkOption {
        type = lib.types.str;
        default = "eko";
        description = "Usuario principal.";
      };
      flakeName = lib.mkOption {
        type = lib.types.str;
        description = "Nombre de la config de este PC en el flake (lo usa rebuild).";
      };
      fastfetchLogo = lib.mkOption {
        type = lib.types.path;
        description = "Imagen de fastfetch de este PC.";
      };
    };
  };
}
