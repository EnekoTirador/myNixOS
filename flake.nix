# ══════════════════════════════════════════════════════════════
#  myNixOS
#  Flake inputs. Every .nix file inside modules/ is loaded automatically.
# ══════════════════════════════════════════════════════════════
{
  inputs = {
    # Stable NixOS. To move to the next release (every May and
    # November): change 26.11 here and in home-manager, then `nix flake update`.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
