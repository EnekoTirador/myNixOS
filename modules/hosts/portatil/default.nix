# Portátil. Todo lo que es SOLO de este PC va aquí (o en hardware.nix).
{ self, ... }: {
  flake.nixosModules.host-portatil = { ... }: {
    imports = [
      # Sistema base + escritorio + apps comunes + docker
      self.nixosModules.profile-workstation
    ];

    networking.hostName = "EkoPortatil";

    # Apariencia de este PC
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.sddmTheme = "astronaut-astronaut";
    my.sddmBackground = ./sddm-fondo.jpg;
    my.sddmAstronautConfig = {
      PartialBlur = "false";
    };

    # Monitores: vacío = niri detecta la pantalla del portátil sola.
    my.monitors = { };

    system.stateVersion = "26.05"; # NO cambiar
  };
}
