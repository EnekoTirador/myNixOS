# Perfiles: grupos de módulos. Cada host importa profile-workstation + sus extras.
{ self, ... }: {
  flake.nixosModules = {
    # Lo que lleva cualquier PC: opciones, sistema, usuario y Home Manager.
    profile-base = { ... }: {
      imports = with self.nixosModules; [
        options
        system-base
        system-nix
        home-manager
        home-eko
      ];
    };

    # Escritorio: niri + SDDM + entorno (tema, bluetooth) + gestor de archivos.
    profile-desktop = { ... }: {
      imports = with self.nixosModules; [
        niri
        desktop-plasma   # prueba de KDE: quitar esta línea para volver a solo niri
        desktop-sddm
        desktop-entorno
        desktop-archivos
      ];
    };

    # Apps comunes a todos los PCs (gaming va en extras/).
    profile-apps = { ... }: {
      imports = with self.nixosModules; [
        apps-terminal
        apps-escritorio
        apps-dev
      ];
    };

    # Un PC de uso diario completo.
    profile-workstation = { ... }: {
      imports = with self.nixosModules; [
        profile-base
        profile-desktop
        profile-apps
      ];
    };
  };
}
