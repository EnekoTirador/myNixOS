# Fastfetch: tu config.jsonc (igual en los dos PCs) y una foto distinta por PC.
#   files/fastfetch.jsonc              → ~/.config/fastfetch/config.jsonc
#   hosts/<pc>/fastfetch-logo.webp     → ~/.config/fastfetch/logo.webp
# Cada host elige su foto con my.fastfetch.logo.
{ ... }: {
  flake.nixosModules.home-eko = { config, lib, ... }:
    let logo = config.my.fastfetch.logo; in {
      home-manager.users.eko = { pkgs, ... }: {
        home.packages = [ pkgs.fastfetch ];

        xdg.configFile."fastfetch/config.jsonc".source = ./files/fastfetch.jsonc;
        xdg.configFile."fastfetch/logo.webp" = lib.mkIf (logo != null) {
          source = logo;
        };
      };
    };
}
