# ══════════════════════════════════════════════════════════════
#  Terminal
#  Zsh and command-line tools.
#  Your user's zsh config is in home/shell.nix.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.apps-terminal = { pkgs, ... }: {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
    };

    environment.systemPackages = with pkgs; [
      # ── Files ───────────────────────────────────────────────
      tree           # folders as a tree
      bat            # cat with colors
      glow           # render .md
      fd             # find files
      ripgrep        # search text (rg)
      fzf            # fuzzy finder
      unzip
      p7zip

      # ── Network ─────────────────────────────────────────────
      wget
      curl

      # ── System ──────────────────────────────────────────────
      btop           # system monitor
      fastfetch      # system info
      psmisc         # killall, pstree, fuser
      wl-clipboard   # wl-copy / wl-paste
    ];
  };
}
