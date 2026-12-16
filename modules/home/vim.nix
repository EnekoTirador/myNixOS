# ══════════════════════════════════════════════════════════════
#  Vim
#  Default editor, with your vimrc (files/vimrc) and the tools it
#  uses: Space c (ShellCheck) and Space f (shfmt).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    environment.variables = {
      EDITOR = "vim";
      VISUAL = "vim";
    };

    home-manager.users.${config.my.user} = { pkgs, ... }: {
      home.file.".vimrc".source = ./files/vimrc;
      home.packages = with pkgs; [ shellcheck shfmt ];
    };
  };
}
