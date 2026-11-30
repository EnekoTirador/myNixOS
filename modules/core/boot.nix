{ ... }: {
  flake.nixosModules.core-boot = { pkgs, ... }: {
    boot.loader.systemd-boot.enable = true;
    # Máximo 10 entradas en el menú de arranque (no se llena /boot)
    boot.loader.systemd-boot.configurationLimit = 10;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.kernelPackages = pkgs.linuxPackages_latest;
  };
}
