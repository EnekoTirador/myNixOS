# Scripts de captura de pantalla (los usan los atajos de niri).
# Guardan en ~/Pictures/Screenshots y copian la imagen al portapapeles.
{ ... }: {
  perSystem = { pkgs, ... }:
    let
      deps = with pkgs; [ grim slurp wl-clipboard swappy coreutils ];
      dest = ''
        dir="$HOME/Pictures/Screenshots"
        mkdir -p "$dir"
        f="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
      '';
    in {
      # Pantalla completa
      packages.screenshot-full = pkgs.writeShellApplication {
        name = "screenshot-full";
        runtimeInputs = deps;
        text = dest + ''
          grim - | tee "$f" | wl-copy --type image/png
        '';
      };

      # Zona seleccionada (Esc cancela sin hacer nada)
      packages.screenshot-area = pkgs.writeShellApplication {
        name = "screenshot-area";
        runtimeInputs = deps;
        text = dest + ''
          area="$(slurp)" || exit 0
          grim -g "$area" - | tee "$f" | wl-copy --type image/png
        '';
      };

      # Zona seleccionada + anotar con swappy
      packages.screenshot-annotate = pkgs.writeShellApplication {
        name = "screenshot-annotate";
        runtimeInputs = deps;
        text = ''
          area="$(slurp)" || exit 0
          grim -g "$area" - | swappy -f -
        '';
      };
    };
}
