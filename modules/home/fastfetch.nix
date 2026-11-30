# Fastfetch: tu config.jsonc (igual en los dos PCs) y una foto distinta por PC.
#   files/fastfetch.jsonc            → ~/.config/fastfetch/config.jsonc
#   hosts/<pc>/fastfetch-logo.webp   → ~/.config/fastfetch/logo.webp
# Cada host elige su foto con my.fastfetchLogo en su configuration.nix.
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, ... }: {
      xdg.configFile."fastfetch/config.jsonc".source = ./files/fastfetch.jsonc;
      xdg.configFile."fastfetch/logo.webp".source = osConfig.my.fastfetchLogo;
    };
  };
}
