{ ... }: {
  flake.nixosModules.core-boot = { lib, pkgs, ... }: {
    boot.loader.systemd-boot.enable = true;
    boot.loader.systemd-boot.configurationLimit = 10;
    boot.loader.efi.canTouchEfiVariables = true;
    # Kernel más reciente por defecto (hardware-nvidia lo cambia al estable)
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
  };
}
