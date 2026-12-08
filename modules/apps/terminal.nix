# Shell y herramientas de terminal / sistema.
{ ... }: {
  flake.nixosModules.apps-terminal = { pkgs, ... }: {
    # Zsh
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
    };

    environment.systemPackages = with pkgs; [
      # ── CLI ─────────────────────────────────────────────────
      # Ver files en formato tree
      tree
      # Descargar archivos
      wget
      curl
      # Visualizar archivos de programación
      bat
      # Unzip
      unzip
      # Compresión de archivos
      p7zip
      # Búsqueda de texto en archivos
      ripgrep
      # Búsqueda de archivos
      fd
      # Buscador difuso
      fzf
      # Visualizar .md
      glow
      # Paquete para el killall
      psmisc

      # ── Sistema ─────────────────────────────────────────────
      # Control de brillo
      brightnessctl
      # Portapapeles Wayland
      wl-clipboard
      # Captura de pantalla
      grim
      # Selección de área
      slurp
      # Anotar capturas
      swappy
      # Monitor de sistema
      btop
      # Info del sistema
      fastfetch
    ];
  };
}
