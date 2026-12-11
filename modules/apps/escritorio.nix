# Apps gráficas de uso diario.
{ ... }: {
  flake.nixosModules.apps-escritorio = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # ── Navegador ───────────────────────────────────────────
      firefox

      # ── Comunicación ────────────────────────────────────────
      # Discord
      vesktop

      # ── Multimedia ──────────────────────────────────────────
      # Reproductor multimedia
      celluloid
      # Visor de imágenes
      imv
      # Grabar pantalla
      obs-studio

      # ── Productividad ───────────────────────────────────────
      # Suite ofimática
      libreoffice
      # Gestor de contraseñas
      keepassxc
      # Lector de PDF
      zathura

      # ── Red ─────────────────────────────────────────────────
      # Cliente torrent
      qbittorrent
    ];
  };
}
