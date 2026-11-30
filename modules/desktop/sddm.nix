{ ... }: {
  flake.nixosModules.desktop-sddm = { pkgs, ... }:
    let
      astronaut = pkgs.sddm-astronaut.override {
        embeddedTheme = "black_hole";
      };
    in {
      services.xserver.enable = true;

      services.displayManager.sddm = {
        enable = true;
        wayland.enable = false;
        theme = "sddm-astronaut-theme";
        package = pkgs.kdePackages.sddm;
        extraPackages = [ astronaut ];
      };

      environment.systemPackages = [ astronaut ];
    };
}
