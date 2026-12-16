# Máquinas virtuales (virt-manager + libvirt).
{ ... }: {
  flake.nixosModules.extras-maquinas-virtuales = { config, ... }: {
    programs.virt-manager.enable = true;
    virtualisation.libvirtd = {
      enable = true;
      qemu.swtpm.enable = true;
    };
    virtualisation.spiceUSBRedirection.enable = true;
    users.users.${config.my.user}.extraGroups = [ "libvirtd" ];
  };
}
