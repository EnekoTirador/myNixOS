{ ... }: {
  flake.nixosModules.user-eko = { pkgs, ... }: {
    users.users."eko" = {
      isNormalUser = true;
      description = "Eneko Tirador";
      # docker y libvirtd los añaden sus propios módulos
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      # Zsh como shell de login (también en la TTY), no solo dentro de kitty
      shell = pkgs.zsh;
    };
  };
}
