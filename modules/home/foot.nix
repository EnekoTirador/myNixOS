# Foot gestionado por Home Manager (sustituye a kitty). Sin modo servidor.
#
# Look: Catppuccin Mocha con acento malva, a juego con el cursor y la
# pantalla de login (desktop/theming.nix, desktop/sddm.nix).
# Fondo translúcido con desenfoque (niri >= 26.04 lo pinta solo).
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, pkgs, ... }:
      let
        # Paleta Catppuccin Mocha (https://catppuccin.com/palette)
        c = {
          rosewater = "f5e0dc"; mauve = "cba6f7"; red = "f38ba8"; peach = "fab387";
          yellow = "f9e2af"; green = "a6e3a1"; teal = "94e2d5"; blue = "89b4fa";
          pink = "f5c2e7"; text = "cdd6f4"; subtext1 = "bac2de"; subtext0 = "a6adc8";
          surface2 = "585b70"; surface1 = "45475a";
          base = "1e1e2e"; crust = "11111b";
        };
      in {
        programs.foot = {
          enable = true;
          server.enable = false;
          settings = {
            main = {
              shell = "zsh";
              # Fuente: se cambia en desktop/theming.nix
              font = "${osConfig.my.theme.font.name}:size=${toString osConfig.my.theme.font.size}";
              pad = "18x14 center";        # margen interior, texto centrado
              term = "xterm-256color";     # TERM estándar para SSH
            };
            csd.preferred = "none";        # sin barra de título
            bell = { urgent = "no"; notify = "no"; visual = "no"; };

            cursor = { style = "beam"; blink = "yes"; beam-thickness = "1.8"; };
            mouse.hide-when-typing = "yes";
            scrollback = {
              lines = 10000;
              indicator-position = "relative";
              indicator-format = "percentage";
            };
            url.style = "curly";

            colors-dark = {
              alpha = "0.70";
              alpha-mode = "matching";     # vim/htop con fondo "normal" también transparentes
              blur = "yes";                # desenfoque detrás (lo hace niri)

              foreground = c.text;  background = c.base;
              regular0 = c.surface1; bright0 = c.surface2;
              regular1 = c.red;      bright1 = c.red;
              regular2 = c.green;    bright2 = c.green;
              regular3 = c.yellow;   bright3 = c.yellow;
              regular4 = c.blue;     bright4 = c.blue;
              regular5 = c.pink;     bright5 = c.pink;
              regular6 = c.teal;     bright6 = c.teal;
              regular7 = c.subtext1; bright7 = c.subtext0;
              "16" = c.peach; "17" = c.rosewater;

              cursor = "${c.crust} ${c.mauve}";
              selection-foreground = c.text;  selection-background = c.surface2;
              urls = c.blue;
              jump-labels = "${c.crust} ${c.mauve}";
              scrollback-indicator = "${c.crust} ${c.mauve}";
              search-box-match = "${c.crust} ${c.mauve}";
              search-box-no-match = "${c.crust} ${c.red}";
            };
          };
        };
        # Ocultar "Foot Client" y "Foot Server" del lanzador
        xdg.desktopEntries = {
          footclient  = { name = "Foot Client"; exec = "footclient";    noDisplay = true; };
          foot-server = { name = "Foot Server"; exec = "foot --server"; noDisplay = true; };
        };
      };
  };
}
