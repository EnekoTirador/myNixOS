# ══════════════════════════════════════════════════════════════
#  Laptop (portatil)
#  Work. Anything ONLY for this PC goes here; the detected
#  hardware is in hardware.nix.
# ══════════════════════════════════════════════════════════════
{ self, ... }: {
  flake.nixosModules.host-portatil = {
    imports = with self.nixosModules; [
      profile-workstation
    ];

    networking.hostName = "EkoPortatil";
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.wallpaper = ./wallpaper.jpg;

    system.stateVersion = "26.05";   # install version: do NOT change
  };
}
