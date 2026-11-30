{ self, ... }: {
  flake.nixosModules.portatilConfiguration = { ... }: {
    imports = [
      # Hardware de esta máquina
      self.nixosModules.portatilHardware

      # Sistema base + escritorio + apps comunes + docker
      self.nixosModules.profile-workstation
    ];

    # Lo único realmente específico de este portátil
    networking.hostName = "EkoPortatil";
    my.fastfetch.logo = ./fastfetch-logo.webp;
    # my.niri.outputs vacío: niri detecta la pantalla del portátil solo

    system.stateVersion = "26.05";
  };
}
