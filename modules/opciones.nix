# Opciones propias (my.*). Cada PC fija las suyas en equipos/<pc>/default.nix,
# así los módulos compartidos no tienen que adivinar en qué PC están.
{ ... }: {
  flake.nixosModules.opciones = { lib, ... }: {
    options.my = {
      user = lib.mkOption {
        type = lib.types.str;
        default = "eko";
        description = "Usuario principal.";
      };
      flakeName = lib.mkOption {
        type = lib.types.str;
        description = "Nombre de la config de este PC en el flake (lo usa rebuild). Se pone solo: es el nombre de su carpeta en modules/equipos/.";
      };
      fastfetchLogo = lib.mkOption {
        type = lib.types.path;
        description = "Imagen de fastfetch de este PC.";
      };
      wallpaper = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        description = "Fondo de escritorio de este PC. null = el de GNOME.";
      };
      theme = {
        cursor = {
          name = lib.mkOption { type = lib.types.str; description = "Nombre del tema de cursor."; };
          package = lib.mkOption { type = lib.types.package; description = "Paquete del tema de cursor."; };
          size = lib.mkOption { type = lib.types.int; description = "Tamaño del cursor."; };
        };
        font = {
          name = lib.mkOption { type = lib.types.str; description = "Fuente principal (terminal y textos monoespaciados)."; };
          package = lib.mkOption { type = lib.types.package; description = "Paquete de la fuente."; };
          size = lib.mkOption { type = lib.types.int; description = "Tamaño de la fuente."; };
        };
      };
    };
  };
}
