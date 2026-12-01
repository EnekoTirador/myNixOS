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
    my.flakeName = "portatil";
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.sddmTheme = "astronaut-astronaut";
    my.sddmBackground = ./sddm-fondo.jpg;
    my.sddmAstronautConfig = {
      PartialBlur = "false";
    };

    system.stateVersion = "26.05";
  };
}
