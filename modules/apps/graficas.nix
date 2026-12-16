# Apps gráficas de uso diario.
# Vídeo, imágenes, PDF y terminal son los de GNOME (Showtime, Loupe, Papers,
# Consola); las que GNOME trae y no quieres se quitan en escritorio/gnome.nix.
{ ... }: {
  flake.nixosModules.apps-graficas = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # ── Navegador ───────────────────────────────────────────
      firefox

      # ── Comunicación ────────────────────────────────────────
      # Discord
      vesktop

      # ── Multimedia ──────────────────────────────────────────
      # Grabar pantalla
      obs-studio

      # ── Productividad ───────────────────────────────────────
      # Suite ofimática
      libreoffice

    ];
  };
}
