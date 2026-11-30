# Git gestionado por Home Manager → genera ~/.config/git/config
# (sustituye a ~/.gitconfig, que se aparta a ~/.gitconfig.old)
{ ... }: {
  flake.nixosModules.home-eko = { ... }: {
    home-manager.users.eko = { ... }: {
      programs.git = {
        enable = true;
        settings = {
          user.name = "Eneko Tirador";
          user.email = "enekotiradorales@gmail.com";
          # El token de GitHub se recuerda 8 horas en memoria (no en disco).
          # Si te lo pide, pégalo desde KeePassXC.
          credential.helper = "cache --timeout=28800";
          pull.rebase = false;
        };
      };
    };
  };
}
