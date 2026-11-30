# Comandos de captura de pantalla (los usan los atajos de niri).
# Guardan en ~/Pictures/Screenshots (crean la carpeta si falta) y copian al portapapeles.
{ ... }: {
  perSystem = { pkgs, ... }:
    let
      deps = with pkgs; [ grim slurp wl-clipboard coreutils ];
      destino = ''
        dir="$HOME/Pictures/Screenshots"
        mkdir -p "$dir"
        f="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
      '';
    in {
      # Pantalla completa
      packages.screenshot-full = pkgs.writeShellApplication {
        name = "screenshot-full";
        runtimeInputs = deps;
        text = destino + ''
          grim - | tee "$f" | wl-copy --type image/png
        '';
      };
      # Zona seleccionada (Esc cancela sin hacer nada)
      packages.screenshot-area = pkgs.writeShellApplication {
        name = "screenshot-area";
        runtimeInputs = deps;
        text = destino + ''
          area="$(slurp)" || exit 0
          grim -g "$area" - | tee "$f" | wl-copy --type image/png
        '';
      };
    };
}
