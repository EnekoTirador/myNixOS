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
        description = "Nombre de la config de este PC en el flake (lo usa rebuild). Se pone solo: es el nombre de la carpeta en modules/hosts/.";
      };
      fastfetchLogo = lib.mkOption {
        type = lib.types.path;
        description = "Imagen de fastfetch de este PC.";
      };
      theme = {
        cursor = {
          name = lib.mkOption { type = lib.types.str; description = "Nombre del tema de cursor."; };
          package = lib.mkOption { type = lib.types.package; description = "Paquete del tema de cursor."; };
          size = lib.mkOption { type = lib.types.int; description = "Tamaño del cursor."; };
        };
        font = {
          name = lib.mkOption { type = lib.types.str; description = "Fuente principal (terminal, login)."; };
          package = lib.mkOption { type = lib.types.package; description = "Paquete de la fuente."; };
          size = lib.mkOption { type = lib.types.int; description = "Tamaño de la fuente."; };
        };
      };
      monitors = lib.mkOption {
        description = ''
          Monitores de este PC para niri (nombres de `niri msg outputs`).
          Vacío = niri los configura solo.
          Ejemplo: { "DP-2" = { mode = "1920x1080@180.003"; x = 1920; }; }
        '';
        default = { };
        type = lib.types.attrsOf (lib.types.submodule {
          options = {
            mode = lib.mkOption { type = lib.types.str; description = "Resolución@Hz."; };
            scale = lib.mkOption { type = lib.types.number; default = 1; description = "Escala."; };
            x = lib.mkOption { type = lib.types.int; default = 0; description = "Posición horizontal."; };
            y = lib.mkOption { type = lib.types.int; default = 0; description = "Posición vertical."; };
          };
        });
      };
    };
  };
}
