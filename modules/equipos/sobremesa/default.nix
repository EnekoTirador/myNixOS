# Sobremesa (trabajo y juegos). Todo lo que es SOLO de este PC va aquí
# (o en hardware.nix, que es el hardware detectado).
{ self, ... }: {
  flake.nixosModules.equipo-sobremesa = { ... }: {
    imports = [
      # Sistema + escritorio + apps comunes
      self.nixosModules.perfil-completo

      # Extras de este PC (modules/extras/)
      self.nixosModules.extras-nvidia
      self.nixosModules.extras-juegos
      self.nixosModules.extras-maquinas-virtuales
    ];

    networking.hostName = "EkoSobremesa";

    # Apariencia de este PC
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.wallpaper = ./fondo.jpg;

    # Monitores: se colocan desde Configuración > Pantallas de GNOME.

    # ── Discos extra ──────────────────────────────────────────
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

    system.stateVersion = "26.05"; # NO cambiar (es la versión con la que se instaló)
  };
}
