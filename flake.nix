{
  inputs = {
    # Paquetes y NixOS: rama ESTABLE (sale cada mayo y noviembre y solo recibe
    # arreglos). Para pasar a la siguiente: cambia 26.11 aquí y en home-manager,
    # y luego `nix flake update` + `rebuild`.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    # Home Manager: tu configuración de usuario (~/.config, dotfiles...).
    # Su rama release-XX.YY tiene que ser la MISMA versión que nixpkgs.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";   # usa el mismo nixpkgs, no descarga otro
    };

    # Estructura del flake: cada .nix de modules/ se carga solo.
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake
    { inherit inputs; }
    (inputs.import-tree ./modules);
}
