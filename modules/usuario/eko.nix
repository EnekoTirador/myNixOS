# Configuración de Home Manager para el usuario eko.
# Aquí va todo lo que vive en /home/eko: programas de usuario y sus dotfiles.
{ ... }: {
  flake.nixosModules.usuario = { config, ... }: {
    home-manager.users.${config.my.user} = { pkgs, ... }: {
      # Versión de Home Manager con la que se creó esta config.
      # Igual que system.stateVersion: NO la cambies aunque actualices.
      home.stateVersion = "26.05";

      # Paquetes solo para tu usuario (de momento vacío; los de sistema
      # siguen en modules/apps/*.nix)
      home.packages = with pkgs; [
      ];
    };
  };
}
