{ ... }: {
  flake.nixosModules.apps-terminal = { ... }: {
    # kitty y starship los instala y configura Home Manager
    # (modules/home/kitty.nix y modules/home/shell.nix)

    # Zsh a nivel de sistema: hace falta para usarlo como shell de login
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
    };
  };
}
