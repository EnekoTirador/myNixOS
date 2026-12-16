# ══════════════════════════════════════════════════════════════
#  Home Manager
#  Manages your /home (dotfiles and settings) from here. Applied
#  with the same `rebuild` as the system; no home-manager command needed.
# ══════════════════════════════════════════════════════════════
{ inputs, ... }: {
  flake.nixosModules.home-manager = { config, ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;                # same packages as the system
      useUserPackages = true;              # no nix-env
      backupFileExtension = "hm-backup";   # if a file already exists, move it aside
    };

    # Version your home was created with. Do NOT change it when upgrading.
    home-manager.users.${config.my.user}.home.stateVersion = "26.05";
  };
}
