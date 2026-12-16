# Ajustes de Nix: flakes, limpieza automática, nix-ld y paquetes no libres.
{ ... }: {
  flake.nixosModules.sistema-nix = { pkgs, ... }: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Borra cada semana las builds de más de 14 días
    nix.gc.automatic = true;
    nix.gc.dates = "weekly";
    nix.gc.options = "--delete-older-than 14d";

    # Deduplica /nix/store: los archivos idénticos se guardan una sola vez
    nix.settings.auto-optimise-store = true;

    # Permite ejecutar binarios dinámicos genéricos (Mason, npm, etc.)
    programs.nix-ld.enable = true;

    # Credenciales de git/ssh por terminal, sin ventana emergente
    programs.ssh.enableAskPassword = false;

    nixpkgs.config.allowUnfree = true;
  };
}
