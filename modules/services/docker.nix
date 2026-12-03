{ ... }: {
  flake.nixosModules.service-docker = { config, ... }: {
    virtualisation.docker.enable = true;
    users.users.${config.my.user}.extraGroups = [ "docker" ];
  };
}
