# Fastfetch: tu config.jsonc (igual en los dos PCs) y una foto distinta por PC.
#   files/fastfetch.jsonc            → ~/.config/fastfetch/config.jsonc
#   equipos/<pc>/fastfetch-logo.webp → ~/.config/fastfetch/logo.txt
# La imagen se convierte UNA vez al compilar con chafa en caracteres de
# colores, así se ve en cualquier terminal (Consola incluida).
{ ... }: {
  flake.nixosModules.usuario = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, pkgs, ... }: {
      xdg.configFile."fastfetch/config.jsonc".source = ./files/fastfetch.jsonc;
      xdg.configFile."fastfetch/logo.txt".source =
        pkgs.runCommand "fastfetch-logo.txt" { nativeBuildInputs = [ pkgs.chafa ]; } ''
          chafa -f symbols --symbols all -c full --preprocess on -s 35x20 --animate off ${osConfig.my.fastfetchLogo} > $out
        '';
    };
  };
}
