# Foot gestionado por Home Manager (sustituye a kitty). Sin modo servidor.
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, pkgs, ... }: {
      programs.foot = {
        enable = true;
        server.enable = false;
        settings = {
          main = {
            shell = "zsh";
            # Fuente: se cambia en desktop/theming.nix
            font = "${osConfig.my.theme.font.name}:size=${toString osConfig.my.theme.font.size}";
            pad = "14x14";
            term = "xterm-256color";   # TERM estándar para SSH
          };
          csd.preferred = "none";      # sin barra de título
          bell = { urgent = "no"; notify = "no"; visual = "no"; };
          colors-dark = {
            alpha = "0.85";
            foreground = "E6E6E6"; background = "1c1c1c";
            selection-foreground = "000000"; selection-background = "E6E6E6";
            urls = "FFFFFF";
            cursor = "000000 FFFFFF";
            regular0 = "262626"; regular1 = "6E6E6E"; regular2 = "8C8C8C"; regular3 = "A8A8A8";
            regular4 = "7A7A7A"; regular5 = "969696"; regular6 = "B4B4B4"; regular7 = "D0D0D0";
            bright0  = "404040"; bright1  = "8A8A8A"; bright2  = "A6A6A6"; bright3  = "C2C2C2";
            bright4  = "999999"; bright5  = "B0B0B0"; bright6  = "CCCCCC"; bright7  = "FFFFFF";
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
