{ self, ... }: {
  flake.nixosModules.sobremesaConfiguration = { pkgs, lib, ... }: {
    imports = [
      # Hardware de esta máquina
      self.nixosModules.sobremesaHardware
      self.nixosModules.hardware-nvidia

      # Sistema base + escritorio + apps comunes + docker
      self.nixosModules.profile-workstation

      # Extras de este PC
      self.nixosModules.service-virtualisation
      self.nixosModules.apps-gaming
    ];

    # Kernel estable: el último puede ir por delante del driver de Nvidia
    boot.kernelPackages = lib.mkForce pkgs.linuxPackages;

    networking.hostName = "EkoSobremesa";
    my.fastfetch.logo = ./fastfetch-logo.webp;

    # Monitores en niri (nombres de `niri msg outputs`)
    my.niri.outputs = {
      "HDMI-A-1" = {
        mode = "1920x1080@60.000";
        scale = 1;
        position = _: { props = { x = 0; y = 0; }; };
      };
      "DP-2" = {
        mode = "1920x1080@180.003";
        scale = 1;
        position = _: { props = { x = 1920; y = 0; }; };
      };
      "DP-3" = {
        mode = "1920x1080@179.998";
        scale = 1;
        position = _: { props = { x = 3840; y = 0; }; };
      };
    };

    # Orden de los monitores en la pantalla de login (X11, nombres distintos a niri)
    services.xserver.displayManager.setupCommands = ''
      ${pkgs.xrandr}/bin/xrandr \
        --output HDMI-0 --mode 1920x1080 --pos 0x0 \
        --output DP-2 --primary --mode 1920x1080 --pos 1920x0 \
        --output DP-4 --mode 1920x1080 --pos 3840x0
    '';

    fileSystems."/mnt/juegos" = {
      device = "/dev/disk/by-uuid/d00b3179-d9ea-435b-8d2b-5a0dccddeb0f";
      fsType = "btrfs";
      options = [ "nofail" ];
    };
    fileSystems."/mnt/vms" = {
      device = "/dev/disk/by-uuid/e3c9415c-b5aa-43a9-971f-2a4615489fcc";
      fsType = "ext4";
      options = [ "nofail" ];
    };

    system.stateVersion = "26.05";
  };
}
