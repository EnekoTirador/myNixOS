# Apps comunes a todos los PCs (gaming va aparte, solo donde haga falta).
{ self, ... }: {
  flake.nixosModules.profile-apps = { ... }: {
    imports = [
      self.nixosModules.apps-browsers
      self.nixosModules.apps-terminal
      self.nixosModules.apps-dev
      self.nixosModules.apps-media
      self.nixosModules.apps-productivity
      self.nixosModules.apps-communication
      self.nixosModules.apps-network
      self.nixosModules.apps-system-tools
      self.nixosModules.apps-cli-tools
    ];
  };
}
