# ══════════════════════════════════════════════════════════════
#  Fastfetch
#  Same config on both PCs (files/fastfetch.jsonc) and one logo per PC
#  (hosts/<pc>/fastfetch-logo.webp), turned into colored text with chafa.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, pkgs, ... }: {
      xdg.configFile."fastfetch/config.jsonc".source = ./files/fastfetch.jsonc;
      xdg.configFile."fastfetch/logo.txt".source =
        pkgs.runCommand "fastfetch-logo.txt" { nativeBuildInputs = [ pkgs.chafa ]; } ''
          chafa -f symbols --symbols all -c full --preprocess on \
            -s 35x20 --animate off ${osConfig.my.fastfetchLogo} > $out
        '';
    };
  };
}
