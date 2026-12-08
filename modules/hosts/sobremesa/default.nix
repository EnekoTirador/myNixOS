# Sobremesa. Todo lo que es SOLO de este PC va aquí (o en hardware.nix).
{ self, ... }: {
  flake.nixosModules.host-sobremesa = { pkgs, ... }: {
    imports = [
      # Sistema base + escritorio + apps comunes + docker
      self.nixosModules.profile-workstation

      # Extras de este PC (modules/extras/)
      self.nixosModules.extras-nvidia
      self.nixosModules.extras-vms
      self.nixosModules.extras-gaming
    ];

    networking.hostName = "EkoSobremesa";

    # Apariencia de este PC
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.sddmTheme = "astronaut-astronaut";
    my.sddmBackground = ./sddm-fondo.jpg;
    my.sddmAstronautConfig = {
      PartialBlur = "false";
    };

    # Monitores en niri (nombres de `niri msg outputs`)
    my.monitors = {
      "HDMI-A-1" = { mode = "1920x1080@60.000";  x = 0; };
      "DP-2"     = { mode = "1920x1080@180.003"; x = 1920; };
      "DP-3"     = { mode = "1920x1080@179.998"; x = 3840; };
    };
    # Los mismos monitores en la pantalla de login (X11: el driver Nvidia
    # les pone otros nombres, por eso van aparte)
    services.xserver.displayManager.setupCommands = ''
      ${pkgs.xrandr}/bin/xrandr \
        --output HDMI-0 --mode 1920x1080 --pos 0x0 \
        --output DP-2 --primary --mode 1920x1080 --pos 1920x0 \
        --output DP-4 --mode 1920x1080 --pos 3840x0
    '';

    # Discos extra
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

    system.stateVersion = "26.05"; # NO cambiar
  };
}
