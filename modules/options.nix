# Opciones propias (my.*) que se fijan en cada host.
# Así los módulos compartidos no tienen que saber en qué PC están.
{ ... }: {
  flake.nixosModules.options = { lib, ... }: {
    options.my = {
      user = lib.mkOption {
        type = lib.types.str;
        default = "eko";
        description = "Usuario principal (grupos de docker, libvirtd...).";
      };

      niri.outputs = lib.mkOption {
        type = lib.types.attrs;
        default = { };
        description = "Monitores de niri de este PC (ver `niri msg outputs`).";
      };

      fastfetch.logo = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        description = "Imagen de fastfetch para este PC.";
      };
    };
  };
}
