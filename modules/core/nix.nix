{ ... }: {
  flake.nixosModules.core-nix = { pkgs, ... }: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Borra cada semana las builds de más de 14 días
    nix.gc.automatic = true;
    nix.gc.dates = "weekly";
    nix.gc.options = "--delete-older-than 14d";

    # Permite ejecutar binarios dinámicos genéricos (Mason, npm, etc.)
    programs.nix-ld.enable = true;

    nixpkgs.config.allowUnfree = true;
  };
}
