# Extras: solo para los PCs que lo importan en su default.nix.
{ ... }: {
  flake.nixosModules.extras-nvidia = { config, pkgs, ... }: {
    # Kernel estable: el último puede ir por delante del driver de Nvidia
    boot.kernelPackages = pkgs.linuxPackages;

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.graphics.enable = true;
    hardware.graphics.enable32Bit = true;
    hardware.nvidia = {
      modesetting.enable = true;
      open = true;  # false si la gráfica es anterior a la serie GTX 16xx / RTX 20xx
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
  };
}
