{ self, ... }: {
  flake.nixosModules.apps-system-tools = { pkgs, ... }:
    let
      myPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      environment.systemPackages = with pkgs; [
        # Control de brillo
        brightnessctl
        # Portapapeles Wayland
        wl-clipboard
        # Captura de pantalla
        grim
        # Selección de área
        slurp
        # Anotar capturas
        swappy
        # Mis scripts de captura (los usan los atajos de niri; también
        # se pueden lanzar a mano: screenshot-full / -area / -annotate)
        myPkgs.screenshot-full
        myPkgs.screenshot-area
        myPkgs.screenshot-annotate
        # Monitor de sistema
        btop
        # Compresión de archivos
        p7zip
        # fastfetch lo instala Home Manager (modules/home/fastfetch.nix)
      ];
    };
}
