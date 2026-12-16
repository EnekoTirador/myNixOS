# ══════════════════════════════════════════════════════════════
#  Profiles
#  Groups of modules. Each PC imports "profile-workstation" and,
#  if needed, some extras (Nvidia, gaming, VMs).
# ══════════════════════════════════════════════════════════════
{ self, ... }: {
  flake.nixosModules = with self.nixosModules; {

    profile-base = {
      imports = [ options system-base system-nix home-manager home-eko ];
    };

    profile-desktop = {
      imports = [ desktop-gnome desktop-theme ];
    };

    profile-apps = {
      imports = [ apps-terminal apps-gui apps-dev ];
    };

    profile-workstation = {
      imports = [ profile-base profile-desktop profile-apps ];
    };
  };
}
