{ self, inputs, ... }:
let
  # Estilo de la barra (Noctalia):
  #   "isla"  → noctalia.toml        (cápsulas flotantes, colores del fondo)
  #   "pixel" → noctalia-pixel.toml  (barra sólida, Gruvbox, fuente pixelada)
  # Cambia esta línea y haz rebuild para pasar de uno a otro.
  estilo = "pixel";

  archivo = {
    isla  = ./noctalia.toml;
    pixel = ./noctalia-pixel.toml;
  }.${estilo};
in {

  perSystem = { pkgs, ... }: {

    packages.myNoctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      settings = builtins.fromTOML (builtins.readFile archivo);
    };
  };
}
