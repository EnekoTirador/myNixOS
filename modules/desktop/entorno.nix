# Cursor, fuente y bluetooth del escritorio.
#
# Cursor y fuente de todo el sistema. Se cambian SOLO aquí:
# niri, foot y la pantalla de login (temas catppuccin) leen estos valores.
# Un PC concreto puede cambiarlos en su default.nix (p. ej. my.theme.cursor.size = 32;).
{ ... }: {
  flake.nixosModules.desktop-entorno = { config, lib, pkgs, ... }:
    let
      tema = config.my.theme;
    in {
      # ── Cursor y fuente ─────────────────────────────────────
      my.theme = {
        cursor = {
          name = lib.mkDefault "catppuccin-mocha-mauve-cursors";
          package = lib.mkDefault pkgs.catppuccin-cursors.mochaMauve;
          size = lib.mkDefault 24;
        };
        font = {
          name = lib.mkDefault "DepartureMono Nerd Font";   # antes: "JetBrainsMono Nerd Font"
          package = lib.mkDefault pkgs.nerd-fonts.departure-mono;   # antes: pkgs.nerd-fonts.jetbrains-mono
          size = lib.mkDefault 12;
        };
      };

      fonts.packages = [ tema.font.package ];   # fontconfig solo ve las fuentes de aquí

      # La misma fuente para todas las apps (GTK, Qt, navegador…), no solo
      # terminal y login: es la que eligen cuando piden "monospace", "sans" o "serif".
      fonts.fontconfig.defaultFonts = {
        monospace = [ tema.font.name ];
        sansSerif = [ tema.font.name ];
        serif     = [ tema.font.name ];
      };
      environment.systemPackages = [
        tema.cursor.package
      ];

      # ── Bluetooth (widget de la barra de Noctalia) ──────────
      hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
    };
}
