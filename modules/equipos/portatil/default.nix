# Portátil (trabajo). Todo lo que es SOLO de este PC va aquí
# (o en hardware.nix, que es el hardware detectado).
{ self, ... }: {
  flake.nixosModules.equipo-portatil = { ... }: {
    imports = [
      # Sistema + escritorio + apps comunes
      self.nixosModules.perfil-completo
    ];

    networking.hostName = "EkoPortatil";

    # Apariencia de este PC
    my.fastfetchLogo = ./fastfetch-logo.webp;
    my.wallpaper = ./fondo.jpg;

    system.stateVersion = "26.05"; # NO cambiar (es la versión con la que se instaló)
  };
}
