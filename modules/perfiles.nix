# Perfiles: grupos de módulos. Cada PC importa "perfil-completo" + sus extras.
{ self, ... }: {
  flake.nixosModules = {
    # Lo que lleva cualquier PC: opciones, sistema, usuario y Home Manager.
    perfil-base = { ... }: {
      imports = with self.nixosModules; [
        opciones
        sistema-base
        sistema-nix
        home-manager
        usuario
      ];
    };

    # Escritorio: GNOME + apariencia (fuente, cursor) + gestor de archivos.
    perfil-escritorio = { ... }: {
      imports = with self.nixosModules; [
        escritorio-gnome
        escritorio-apariencia
        escritorio-archivos
      ];
    };

    # Apps comunes a todos los PCs (juegos va en extras/).
    perfil-apps = { ... }: {
      imports = with self.nixosModules; [
        apps-terminal
        apps-graficas
        apps-programacion
      ];
    };

    # Un PC de uso diario completo.
    perfil-completo = { ... }: {
      imports = with self.nixosModules; [
        perfil-base
        perfil-escritorio
        perfil-apps
      ];
    };
  };
}
