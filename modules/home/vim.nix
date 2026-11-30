# Vim para scripts de bash: un solo vimrc, sin plugins.
# Genera ~/.vimrc (si ya tenías uno, queda como ~/.vimrc.hm-backup).
# El vimrc se edita en modules/home/files/vimrc.
# EDITOR=vim está en modules/apps/dev.nix.
{ ... }: {
  flake.nixosModules.home-eko = { ... }: {
    home-manager.users.eko = { pkgs, ... }: {
      home.file.".vimrc".source = ./files/vimrc;

      # Herramientas que usan Espacio c (ShellCheck) y Espacio f (shfmt)
      home.packages = with pkgs; [
        shellcheck
        shfmt
      ];
    };
  };
}
