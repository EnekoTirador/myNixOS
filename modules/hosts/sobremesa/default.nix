# ══════════════════════════════════════════════════════════════
#  Desktop PC (sobremesa)
#  Work and gaming. Anything ONLY for this PC goes here; the
#  detected hardware is in hardware.nix.
# ══════════════════════════════════════════════════════════════
{ self, ... }: {
  flake.nixosModules.host-sobremesa = {
    imports = with self.nixosModules; [
      profile-workstation
      extras-nvidia
      extras-gaming
      extras-vms
    ];

    networking.hostName = "EkoSobremesa";
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.wallpaper = ./wallpaper.jpg;

    # ── Extra disks ───────────────────────────────────────────
    fileSystems."/mnt/juegos" = {
      device = "/dev/disk/by-uuid/d00b3179-d9ea-435b-8d2b-5a0dccddeb0f";
      fsType = "btrfs";
      options = [ "nofail" ];   # boot anyway if the disk is missing
    };
    fileSystems."/mnt/vms" = {
      device = "/dev/disk/by-uuid/e3c9415c-b5aa-43a9-971f-2a4615489fcc";
      fsType = "ext4";
      options = [ "nofail" ];
    };

    system.stateVersion = "26.05";   # install version: do NOT change
  };
}
