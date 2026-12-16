# KDE Plasma 6, para probarlo junto a niri.
# En la pantalla de login (SDDM) eliges la sesión: "niri" o "Plasma (Wayland)".
# Cursor y fuente siguen saliendo de desktop/entorno.nix.
# Para quitarlo: borra este archivo y la línea desktop-plasma de profiles.nix.
{ ... }: {
  flake.nixosModules.desktop-plasma = { lib, pkgs, ... }: {
    services.desktopManager.plasma6.enable = true;

    # niri y Plasma quieren ser la sesión por defecto: gana niri (la de siempre).
    services.displayManager.defaultSession = lib.mkForce "niri";

    # Apps que Plasma instala por defecto y que no quieres (añade o quita a tu gusto).
    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      elisa        # reproductor de música
      khelpcenter  # ayuda de KDE
      krdp         # escritorio remoto
    ];
  };
}
