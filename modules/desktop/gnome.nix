# ══════════════════════════════════════════════════════════════
#  GNOME
#  Desktop and login screen (GDM). Your user settings (wallpaper,
#  theme, keyboard, enabled extensions) live in home/gnome.nix.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.desktop-gnome = { pkgs, ... }: {
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    # ── GNOME apps you don't want ─────────────────────────────
    # To get one back, remove it from the list
    environment.gnome.excludePackages = with pkgs; [
      gnome-tour          # welcome tour
      epiphany            # web browser
      geary               # email
      gnome-music         # music
      decibels            # audio player
      gnome-contacts      # contacts
      gnome-maps          # maps
      gnome-weather       # weather
      gnome-connections   # remote desktop
      snapshot            # camera
      simple-scan         # scanner
      yelp                # help
    ];

    # ── Extras ────────────────────────────────────────────────
    environment.systemPackages = with pkgs; [
      gnome-tweaks                   # settings GNOME hides
      gnomeExtensions.appindicator   # tray icons (Steam, Discord...)
    ];
    services.udev.packages = [ pkgs.gnome-settings-daemon ];   # needed by the tray
  };
}
