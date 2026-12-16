# ══════════════════════════════════════════════════════════════
#  Gaming
#  Steam and tools. Only on the PCs that import it.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.extras-gaming = { pkgs, ... }: {
    programs.steam.enable = true;
    programs.gamemode.enable = true;    # more performance while playing
    programs.gamescope.enable = true;   # isolate a game in its own window
    services.flatpak.enable = true;     # apps that aren't in nixpkgs

    environment.systemPackages = with pkgs; [
      mangohud     # FPS and temperature overlay
      lutris       # Games outside of Steam (WoW)
      pulseaudio   # audio commands (pactl)
    ];
  };
}
