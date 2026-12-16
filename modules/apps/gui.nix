# ══════════════════════════════════════════════════════════════
#  Desktop apps
#  Video, images, PDF and terminal are GNOME's own
#  (Showtime, Loupe, Papers and Console).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.apps-gui = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vivaldi       # web browser
      (discord.override { withOpenASAR = true;})       # Messages
      obs-studio    # screen recording
      libreoffice   # office suite
    ];
  };
}
