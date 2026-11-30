# Helium (navegador) como paquete del flake: `nix build .#helium`.
# Para actualizarlo, cambia version y hash en _helium.nix.
{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.helium = pkgs.callPackage ./_helium.nix { };
  };
}
