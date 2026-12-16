# ══════════════════════════════════════════════════════════════
#  Development
#  Editors, compilers, git and Docker.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.apps-dev = { config, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vscode
      vim       # its config is in home/vim.nix
      python3
      gcc
      git
      lazygit   # git with menus in the terminal
    ];

    # ── Docker ────────────────────────────────────────────────
    virtualisation.docker.enable = true;
    users.users.${config.my.user}.extraGroups = [ "docker" ];
  };
}
