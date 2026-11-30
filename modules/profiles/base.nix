# Lo que lleva cualquier PC: opciones, núcleo del sistema, usuario y Home Manager.
{ self, ... }: {
  flake.nixosModules.profile-base = { ... }: {
    imports = [
      self.nixosModules.options

      self.nixosModules.core-nix
      self.nixosModules.core-boot
      self.nixosModules.core-locale
      self.nixosModules.core-network

      self.nixosModules.user-eko
      self.nixosModules.home-manager
      self.nixosModules.home-eko
    ];
  };
}
