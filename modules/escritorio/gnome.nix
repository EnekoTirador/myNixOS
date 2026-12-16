# Escritorio GNOME con su pantalla de inicio de sesión (GDM).
#
# Lo que es del sistema va aquí. Los ajustes de tu usuario (fondo, cursor,
# fuente, teclado, extensiones activas) van en usuario/gnome.nix.
{ ... }: {
  flake.nixosModules.escritorio-gnome = { pkgs, ... }: {
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    # Apps que GNOME instala por defecto y que no quieres.
    # Para recuperar una, bórrala de la lista y haz rebuild.
    environment.gnome.excludePackages = with pkgs; [
      gnome-tour         # tour de bienvenida
      epiphany           # navegador (ya tienes Firefox)
      geary              # correo
      gnome-music        # música
      decibels           # reproductor de audio
      gnome-contacts     # contactos
      gnome-maps         # mapas
      gnome-weather      # tiempo
      gnome-connections  # escritorio remoto
      snapshot           # cámara
      simple-scan        # escáner
      yelp               # ayuda
    ];

    # Extensiones disponibles (se activan en usuario/gnome.nix)
    environment.systemPackages = with pkgs; [
      gnomeExtensions.appindicator   # iconos de bandeja (Steam, Discord, KeePassXC...)
      gnome-tweaks                   # ajustes extra que GNOME no enseña
    ];

    # Necesario para que funcione la extensión de bandeja
    services.udev.packages = [ pkgs.gnome-settings-daemon ];
  };
}
