# ══════════════════════════════════════════════════════════════
#  Nix
#  Flakes, automatic cleanup and unfree software.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.system-nix = { ... }: {
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nixpkgs.config.allowUnfree = true;   # Steam, VS Code, Nvidia...

    # ── Disk space ────────────────────────────────────────────
    # Every week, delete system generations older than 14 days
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    # Identical files in /nix/store are stored only once
    nix.settings.auto-optimise-store = true;

    # ── Compatibility ─────────────────────────────────────────
    # Run binaries downloaded outside Nix (npm, Mason, etc.)
    programs.nix-ld.enable = true;

    # git/ssh passwords in the terminal, no popup window
    programs.ssh.enableAskPassword = false;
  };
}
