# ══════════════════════════════════════════════════════════════
#  Theme
#  System-wide cursor and font. Change them here; a single PC
#  can override them (e.g. my.theme.cursor.size = 32).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.desktop-theme = { config, lib, pkgs, ... }:
    let
      theme = config.my.theme;
    in {
      my.theme = {
        cursor = {
          name    = lib.mkDefault "catppuccin-mocha-mauve-cursors";
          package = lib.mkDefault pkgs.catppuccin-cursors.mochaMauve;
          size    = lib.mkDefault 24;
        };
        font = {
          name    = lib.mkDefault "DepartureMono Nerd Font";
          package = lib.mkDefault pkgs.nerd-fonts.departure-mono;
          size    = lib.mkDefault 12;
        };
      };

      fonts.packages = [ theme.font.package ];
      environment.systemPackages = [ theme.cursor.package ];

      # Default font for apps that don't pick one
      fonts.fontconfig.defaultFonts = {
        monospace = [ theme.font.name ];
        sansSerif = [ theme.font.name ];
        serif     = [ theme.font.name ];
      };
    };
}
