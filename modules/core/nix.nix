{ ... }: {
  flake.nixosModules.core-nix = { pkgs, ... }: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Borra generaciones viejas cada semana (se quedan las de los últimos 14 días)
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    # Junta archivos repetidos del /nix/store para ahorrar espacio
    nix.optimise.automatic = true;

    # Permite ejecutar binarios dinámicos genéricos (Mason, npm, etc.)
    programs.nix-ld.enable = true;

    nixpkgs.config.allowUnfree = true;
  };
}
