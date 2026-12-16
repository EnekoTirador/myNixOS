# Juegos: Steam, Flatpak y herramientas. Solo en los PCs que lo importan.
{ ... }: {
  flake.nixosModules.extras-juegos = { pkgs, ... }: {
    programs.steam.enable = true;
    services.flatpak.enable = true;

    # Optimiza CPU/GPU mientras juegas (se activa por juego)
    programs.gamemode.enable = true;

    # Compositor anidado, útil para aislar un juego en un monitor
    programs.gamescope.enable = true;

    environment.systemPackages = with pkgs; [
      # Overlay con FPS, temperaturas y uso de GPU
      mangohud
      # Audio
      pulseaudio
    ];
  };
}
