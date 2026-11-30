# Un PC de uso diario completo. Los hosts importan esto + lo suyo.
{ self, ... }: {
  flake.nixosModules.profile-workstation = { ... }: {
    imports = [
      self.nixosModules.profile-base
      self.nixosModules.profile-desktop
      self.nixosModules.profile-apps
      self.nixosModules.service-docker
    ];
  };
}
