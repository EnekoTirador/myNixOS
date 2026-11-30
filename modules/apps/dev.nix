{ ... }: {
  flake.nixosModules.apps-dev = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # Texto (el ~/.vimrc lo pone Home Manager: modules/home/vim.nix)
      vim
      # LSP para vim
      python3
      # Programar
      vscode
      # Compilador C/C++
      gcc
      # Git (la config la pone Home Manager: modules/home/git.nix)
      git
      # Menú git en la terminal
      lazygit
    ];

    # Vim como editor por defecto (git, sudoedit...) en vez de nano.
    # nano lo pone con mkDefault, así que esto gana sin más.
    environment.variables = {
      EDITOR = "vim";
      VISUAL = "vim";
    };
  };
}
