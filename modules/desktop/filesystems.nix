{ inputs, ... }: {
  flake.nixosModules.desktop-filesystems = { config, pkgs, ... }: {
    imports = [ inputs.luciole.nixosModules.default ];

    # Gestor de archivos
    programs.luciole.enable = true;

    # Papelera, carpetas remotas y dispositivos montados
    services.gvfs.enable = true;
    services.upower.enable = true;

    # Diálogos de Abrir/Guardar con Luciole (gtk de reserva)
    xdg.portal = {
      extraPortals = [
        config.programs.luciole.package
        pkgs.xdg-desktop-portal-gtk
      ];
      # Esto puede ir tanto en niri.nix como aquí
      # Se deja aquí para que todo lo de Luciole esté en el mismo sitio
      config.niri = {
        default = [ "gnome" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };

    environment.systemPackages = with pkgs; [
      # Automontar pendrives
      udiskie
    ];
  };
}
