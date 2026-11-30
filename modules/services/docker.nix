{ ... }: {
  flake.nixosModules.service-docker = { config, pkgs, ... }: {
    virtualisation.docker.enable = true;

    # El grupo docker solo se añade donde docker está activado
    users.users.${config.my.user}.extraGroups = [ "docker" ];

    environment.systemPackages = with pkgs; [
      docker
    ];
  };
}
