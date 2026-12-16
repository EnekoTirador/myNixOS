# Ajustes de GNOME de tu usuario (lo que cambiarías en Configuración).
# Se aplican en cada rebuild. Si cambias algo de esto desde Configuración,
# el siguiente rebuild lo vuelve a dejar como está aquí.
#
# Para ver cómo se llama un ajuste: cámbialo en Configuración y mira
# `dconf watch /` en una terminal mientras lo haces.
{ ... }: {
  flake.nixosModules.usuario = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, lib, pkgs, ... }:
      let
        tema = osConfig.my.theme;
        fondo = osConfig.my.wallpaper;
      in {
        dconf.settings = {
          # ── Teclado ─────────────────────────────────────────
          "org/gnome/desktop/input-sources" = {
            sources = [ (lib.hm.gvariant.mkTuple [ "xkb" "es" ]) ];
          };

          # ── Aspecto ─────────────────────────────────────────
          "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            cursor-theme = tema.cursor.name;
            cursor-size = tema.cursor.size;
            monospace-font-name = "${tema.font.name} ${toString tema.font.size}";
            show-battery-percentage = true;
          };

          # ── Ventanas ────────────────────────────────────────
          "org/gnome/desktop/wm/preferences" = {
            button-layout = "appmenu:minimize,maximize,close";
          };

          # ── Touchpad (portátil) ─────────────────────────────
          "org/gnome/desktop/peripherals/touchpad" = {
            tap-to-click = true;
            natural-scroll = true;
          };

          # ── Extensiones ─────────────────────────────────────
          "org/gnome/shell" = {
            disable-user-extensions = false;
            enabled-extensions = [
              pkgs.gnomeExtensions.appindicator.extensionUuid
            ];
          };
        } // lib.optionalAttrs (fondo != null) {
          # ── Fondo de escritorio (my.wallpaper en el PC) ─────
          "org/gnome/desktop/background" = {
            picture-uri = "file://${fondo}";
            picture-uri-dark = "file://${fondo}";
            picture-options = "zoom";
          };
          "org/gnome/desktop/screensaver" = {
            picture-uri = "file://${fondo}";
          };
        };
      };
  };
}
