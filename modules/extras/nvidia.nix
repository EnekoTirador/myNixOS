# ══════════════════════════════════════════════════════════════
#  Nvidia
#  Proprietary driver. Only on the PCs that import it.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.extras-nvidia = { config, pkgs, ... }: {
    # Stable kernel: the latest one is sometimes ahead of the driver
    boot.kernelPackages = pkgs.linuxPackages;

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.graphics = {
      enable = true;
      enable32Bit = true;   # 32-bit games
    };
    hardware.nvidia = {
      modesetting.enable = true;
      open = true;   # false if the GPU is older than GTX 16xx / RTX 20xx
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
  };
}
