# Niri (compositor). Atajos, input y aspecto comunes a todos los PCs.
# Los monitores de cada PC van en su host: my.monitors (ver options.nix).
{ self, inputs, ... }: {

  flake.nixosModules.niri = { config, pkgs, lib, ... }:
    let
      misPaquetes = self.packages.${pkgs.stdenv.hostPlatform.system};

      monitores = lib.mapAttrs (_: m: {
        inherit (m) mode scale;
        position = _: { props = { inherit (m) x y; }; };
      }) config.my.monitors;

      myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
        inherit pkgs;
        settings = {
          spawn-at-startup = [
            (lib.getExe misPaquetes.myNoctalia)
          ];

          input = {
            keyboard = {
              xkb.layout = "es";
            };
            touchpad = {
              tap = [];
              natural-scroll = [];
              click-method = "clickfinger";
            };
          };
          # Cursor: se cambia en desktop/entorno.nix
          cursor = {
            xcursor-theme = config.my.theme.cursor.name;
            xcursor-size = config.my.theme.cursor.size;
          };
          environment = {
            XCURSOR_THEME = config.my.theme.cursor.name;
            XCURSOR_SIZE = toString config.my.theme.cursor.size;
          };

          layout = {
            gaps = 12;
            focus-ring = [];
            background-color = "transparent";
          };
          outputs = monitores;
          layer-rules = [
            {
              matches = [ { namespace = "^noctalia-wallpaper"; } ];
              place-within-backdrop = true;
            }
          ];

          # Workspaces fijos del 1 al 7 EN CADA MONITOR: niri los mantiene aunque
          # estén vacíos, así cada barra muestra siempre 1 2 3 4 5 6 7.
          # Niri no deja repetir nombres, así que se llaman "<monitor>-<n>"
          # (p. ej. "DP-2-3"); la barra enseña solo el número. Sin my.monitors
          # (portátil) se crean "1".."7" en la única pantalla.
          # A partir del 8 siguen siendo dinámicos.
          workspaces =
            let numeros = map toString (lib.range 1 7);
            in if config.my.monitors == { }
              then lib.genAttrs numeros (_: null)
              else lib.listToAttrs (lib.concatMap (monitor:
                map (n: lib.nameValuePair "${monitor}-${n}" { open-on-output = monitor; }) numeros
              ) (lib.attrNames config.my.monitors));
          window-rules = [
            {
              matches = [ { app-id = "^foot$"; } ];
              draw-border-with-background = false;
            }
          ];

          binds = {
            "Mod+S".spawn-sh =
              "${lib.getExe misPaquetes.myNoctalia} msg panel-toggle launcher";
            "Mod+Return".spawn-sh = lib.getExe pkgs.foot;
            "Mod+Q".close-window = [];
            "Mod+F".maximize-column = [];
            "Mod+G".fullscreen-window = [];
            "Mod+Shift+F".toggle-window-floating = [];
            "Mod+C".center-column = [];
            "Mod+O".toggle-overview = [];

            "Mod+H".focus-column-left = [];
            "Mod+L".focus-column-right = [];
            "Mod+K".focus-window-up = [];
            "Mod+J".focus-window-down = [];

            "Mod+Left".focus-column-left = [];
            "Mod+Right".focus-column-right = [];
            "Mod+Up".focus-window-up = [];
            "Mod+Down".focus-window-down = [];

            "Mod+Shift+H".move-column-left = [];
            "Mod+Shift+L".move-column-right = [];
            "Mod+Shift+K".move-window-up = [];
            "Mod+Shift+J".move-window-down = [];

            "Mod+1".focus-workspace = 1;
            "Mod+2".focus-workspace = 2;
            "Mod+3".focus-workspace = 3;
            "Mod+4".focus-workspace = 4;
            "Mod+5".focus-workspace = 5;
            "Mod+6".focus-workspace = 6;
            "Mod+7".focus-workspace = 7;
            "Mod+8".focus-workspace = 8;
            "Mod+9".focus-workspace = 9;
            "Mod+0".focus-workspace = 10;

            "Mod+Shift+1".move-column-to-workspace = 1;
            "Mod+Shift+2".move-column-to-workspace = 2;
            "Mod+Shift+3".move-column-to-workspace = 3;
            "Mod+Shift+4".move-column-to-workspace = 4;
            "Mod+Shift+5".move-column-to-workspace = 5;
            "Mod+Shift+6".move-column-to-workspace = 6;
            "Mod+Shift+7".move-column-to-workspace = 7;
            "Mod+Shift+8".move-column-to-workspace = 8;
            "Mod+Shift+9".move-column-to-workspace = 9;
            "Mod+Shift+0".move-column-to-workspace = 10;

            # Cambiar el foco de monitor
            "Mod+Shift+Left".focus-monitor-left = [];
            "Mod+Shift+Right".focus-monitor-right = [];

            # Mover la columna entera a otro monitor
            "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = [];
            "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = [];

            # Mover solo la ventana enfocada a otro monitor
            "Mod+Alt+Left".move-window-to-monitor-left = [];
            "Mod+Alt+Right".move-window-to-monitor-right = [];

            "Mod+Ctrl+H".set-column-width = "-5%";
            "Mod+Ctrl+L".set-column-width = "+5%";
            "Mod+Ctrl+J".set-window-height = "-5%";
            "Mod+Ctrl+K".set-window-height = "+5%";

            "Mod+WheelScrollDown".focus-column-left = [];
            "Mod+WheelScrollUp".focus-column-right = [];
            "Mod+Ctrl+WheelScrollDown".focus-workspace-down = [];
            "Mod+Ctrl+WheelScrollUp".focus-workspace-up = [];

            "XF86AudioMute".spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            "XF86AudioRaiseVolume".spawn-sh = "wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%+";
            "XF86AudioLowerVolume".spawn-sh = "wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%-";

            "XF86MonBrightnessDown".spawn-sh = "brightnessctl set 5%-";
            "XF86MonBrightnessUp".spawn-sh = "brightnessctl set 5%+";

            # Captura de pantalla completa
            "Print".spawn-sh = lib.getExe misPaquetes.screenshot-full;
            # Captura de un área seleccionada
            "Shift+Print".spawn-sh = lib.getExe misPaquetes.screenshot-area;
            "Mod+Ctrl+S".spawn-sh = lib.getExe misPaquetes.screenshot-area;
            # Captura de área + anotar con swappy
            "Ctrl+Print".spawn-sh = "grim -g \"$(slurp)\" - | swappy -f -";

            "Mod+X".spawn-sh = "${lib.getExe misPaquetes.myNoctalia} msg session lock";
          };
        };
      };
    in {
      programs.niri = {
        enable = true;
        package = myNiri;
      };

      # Necesario para que niri ejecute apps X11 (Steam, Proton...)
      environment.systemPackages = [ pkgs.xwayland-satellite ];
    };
}
