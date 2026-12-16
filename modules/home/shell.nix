# ══════════════════════════════════════════════════════════════
#  Zsh + Starship
#  Your ~/.zshrc. Autosuggestions, highlighting and completion
#  come from the system (apps/terminal.nix).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.home-eko = { config, ... }: {
    home-manager.users.${config.my.user} = { config, osConfig, ... }: {
      programs.zsh = {
        enable = true;
        enableCompletion = false;   # the system already does it

        # ~/.zshrc and ~/.zsh_history where they always were
        dotDir = config.home.homeDirectory;
        history.path = "${config.home.homeDirectory}/.zsh_history";

        shellAliases.l = "ls -l";
        setOptions = [ "INTERACTIVE_COMMENTS" ];   # allow pasting commands with # comments

        initContent = ''
          # rebuild: apply this PC's config
          rebuild() {
            sudo nixos-rebuild switch --flake ~/myNixOS#${osConfig.my.flakeName}
          }

          # fastfetch when opening the terminal (not inside nix-shell)
          [[ -z $IN_NIX_SHELL ]] && fastfetch

          # Ctrl+arrows jump words, Ctrl+Backspace/Delete remove them
          bindkey '^[[1;5D' backward-word
          bindkey '^[[1;5C' forward-word
          bindkey '^H'      backward-kill-word
          bindkey '^[[3;5~' kill-word
          WORDCHARS=''${WORDCHARS//[\/.-]/}
        '';
      };

      programs.starship.enable = true;
      xdg.configFile."starship.toml".source = ./files/starship.toml;
    };
  };
}
