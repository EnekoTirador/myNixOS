# ══════════════════════════════════════════════════════════════
#  GNOME settings
#  What you'd change in Settings, but fixed: every rebuild puts
#  it back. To find a setting's name, run `dconf watch /` and
#  change it in Settings.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { osConfig, lib, pkgs, ... }:
      let
        theme     = osConfig.my.theme;
        wallpaper = osConfig.my.wallpaper;
      in {
        dconf.settings = {
          # ── Keyboard ────────────────────────────────────────
          "org/gnome/desktop/input-sources" = {
            sources = [ (lib.hm.gvariant.mkTuple [ "xkb" "es" ]) ];
          };

          # ── Look ────────────────────────────────────────────
          "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            icon-theme = "Adwaita";
            cursor-theme = theme.cursor.name;
            cursor-size = theme.cursor.size;
            monospace-font-name = "${theme.font.name} ${toString theme.font.size}";
            show-battery-percentage = true;
          };
          "org/gnome/desktop/wm/preferences" = {
            button-layout = "appmenu:minimize,maximize,close";
          };

          # ── Touchpad ────────────────────────────────────────
          "org/gnome/desktop/peripherals/touchpad" = {
            tap-to-click = true;
            natural-scroll = true;
          };

          # ── Extensions ──────────────────────────────────────
          "org/gnome/shell" = {
            disable-user-extensions = false;
            enabled-extensions = [ pkgs.gnomeExtensions.appindicator.extensionUuid ];
          };
        }
        // lib.optionalAttrs (wallpaper != null) {
          # ── Wallpaper (my.wallpaper of the PC) ──────────────
          "org/gnome/desktop/background" = {
            picture-uri = "file://${wallpaper}";
            picture-uri-dark = "file://${wallpaper}";
            picture-options = "zoom";
          };
          "org/gnome/desktop/screensaver".picture-uri = "file://${wallpaper}";
        };
      };
  };
}
