# Programación y contenedores.
{ ... }: {
  flake.nixosModules.apps-programacion = { config, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # Texto
      vim
      # LSP para vim
      python3
      # Programar
      vscode
      # Compilador C/C++
      gcc
      # Git
      git
      # Menú git en la terminal
      lazygit
    ];

    # ── Docker ────────────────────────────────────────────────
    virtualisation.docker.enable = true;
    users.users.${config.my.user}.extraGroups = [ "docker" ];
  };
}
