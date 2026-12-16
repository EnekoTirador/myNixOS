# ══════════════════════════════════════════════════════════════
#  Desktop apps
#  Video, images, PDF and terminal are GNOME's own
#  (Showtime, Loupe, Papers and Console).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.apps-gui = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      firefox       # web browser
      vesktop       # Discord
      obs-studio    # screen recording
      libreoffice   # office suite
    ];
  };
}
