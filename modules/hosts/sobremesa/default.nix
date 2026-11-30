# El nombre de la config = el hostname, así `nixos-rebuild switch --flake ~/myNixOS`
# elige la de este PC solo.
{ self, inputs, ... }: {
  flake.nixosConfigurations.EkoSobremesa = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.sobremesaConfiguration
    ];
  };
}
