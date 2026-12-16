# ══════════════════════════════════════════════════════════════
#  Virtual machines
#  virt-manager + libvirt (QEMU/KVM).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.extras-vms = { config, ... }: {
    programs.virt-manager.enable = true;
    virtualisation.libvirtd = {
      enable = true;
      qemu.swtpm.enable = true;   # virtual TPM (Windows 11)
    };
    virtualisation.spiceUSBRedirection.enable = true;   # pass USB devices to the VM
    users.users.${config.my.user}.extraGroups = [ "libvirtd" ];
  };
}
