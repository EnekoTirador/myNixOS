# Vim para scripts de bash: un solo vimrc, sin plugins.
# Genera ~/.vimrc (si ya tenías uno, queda como ~/.vimrc.hm-backup).
# El vimrc se edita en modules/home/files/vimrc.
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    # Vim como editor por defecto (git, sudoedit, nixkeep...) en vez de nano.
    # nano lo pone con mkDefault, así que esto gana sin más.
    environment.variables = {
      EDITOR = "vim";
      VISUAL = "vim";
    };

    home-manager.users.${config.my.user} = { pkgs, ... }: {
      home.file.".vimrc".source = ./files/vimrc;

      # Herramientas que usan Espacio c (ShellCheck) y Espacio f (shfmt)
      home.packages = with pkgs; [
        shellcheck
        shfmt
      ];
    };
  };
}
