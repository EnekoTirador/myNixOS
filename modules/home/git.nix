# ══════════════════════════════════════════════════════════════
#  Git
#  Your ~/.config/git/config. The GitHub token stays in ~/.git-credentials.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user}.programs.git = {
      enable = true;
      settings = {
        user.name = "Eneko Tirador";
        user.email = "enekotiradorales@gmail.com";
        credential.helper = "cache --timeout=28800";   # remember the token for 8 h
        pull.rebase = false;
      };
    };
  };
}
