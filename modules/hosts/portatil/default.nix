{ self, inputs, ... }: {
  flake.nixosConfigurations.portatil = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.portatilConfiguration
    ];
  };
}
