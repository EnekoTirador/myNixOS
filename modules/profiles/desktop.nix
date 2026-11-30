# Escritorio: niri + SDDM + temas + sistemas de archivos.
{ self, ... }: {
  flake.nixosModules.profile-desktop = { ... }: {
    imports = [
      self.nixosModules.niri
      self.nixosModules.desktop-sddm
      self.nixosModules.desktop-theming
      self.nixosModules.desktop-filesystems
      self.nixosModules.hardware-bluetooth
    ];
  };
}
