{ ... }: {
  flake.nixosModules.user-eko = { config, pkgs, ... }: {
    users.users.${config.my.user} = {
      isNormalUser = true;
      description = "Eneko Tirador";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
      ];
      packages = with pkgs; [ ];
    };
  };
}
