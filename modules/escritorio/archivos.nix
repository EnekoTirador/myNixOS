# Archivos: papelera, carpetas remotas y pendrives (el gestor es Nautilus, de GNOME).
{ ... }: {
  flake.nixosModules.escritorio-archivos = { ... }: {
    services.gvfs.enable = true;
    services.udisks2.enable = true;
  };
}
