# Cursor y fuente de todo el sistema. Se cambian SOLO aquí:
# GNOME los lee en usuario/gnome.nix (la terminal, Consola, usa esta fuente).
# Un PC concreto puede cambiarlos en su default.nix (p. ej. my.theme.cursor.size = 32;).
{ ... }: {
  flake.nixosModules.escritorio-apariencia = { config, lib, pkgs, ... }:
    let
      tema = config.my.theme;
    in {
      my.theme = {
        cursor = {
          name = lib.mkDefault "catppuccin-mocha-mauve-cursors";
          package = lib.mkDefault pkgs.catppuccin-cursors.mochaMauve;
          size = lib.mkDefault 24;
        };
        font = {
          name = lib.mkDefault "DepartureMono Nerd Font";
          package = lib.mkDefault pkgs.nerd-fonts.departure-mono;
          size = lib.mkDefault 12;
        };
      };

      fonts.packages = [ tema.font.package ];

      # La misma fuente para las apps que piden "monospace", "sans" o "serif".
      fonts.fontconfig.defaultFonts = {
        monospace = [ tema.font.name ];
        sansSerif = [ tema.font.name ];
        serif     = [ tema.font.name ];
      };

      environment.systemPackages = [ tema.cursor.package ];
    };
}
