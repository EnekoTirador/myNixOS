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
<<<<<<< HEAD
=======
      # Gestor de contraseñas
      keepassxc
>>>>>>> 7dab0a660a60921bb32065a2b8de1ce3c5175a1c
      # Lector de PDF
      zathura

      # ── Red ─────────────────────────────────────────────────
      # Cliente torrent
      qbittorrent
    ];
  };
}
