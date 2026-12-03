# Fastfetch: tu config.jsonc (igual en los dos PCs) y una foto distinta por PC.
#   files/fastfetch.jsonc            → ~/.config/fastfetch/config.jsonc
#   hosts/<pc>/fastfetch-logo.webp   → ~/.config/fastfetch/logo.sixel
# foot pinta imágenes en sixel, pero el fastfetch de nixpkgs no sabe
# convertirlas: las convertimos UNA vez al compilar con chafa.
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, pkgs, ... }: {
      xdg.configFile."fastfetch/config.jsonc".source = ./files/fastfetch.jsonc;
      xdg.configFile."fastfetch/logo.sixel".source =
        pkgs.runCommand "fastfetch-logo.sixel" { nativeBuildInputs = [ pkgs.chafa ]; } ''
          chafa -f sixels -s 35x20 --animate off ${osConfig.my.fastfetchLogo} > $out
        '';
    };
  };
}
