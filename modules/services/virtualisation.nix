{ ... }:{
    flake.nixosModules.service-virtualisation = { config, ... }: {
        programs.virt-manager.enable = true;
        virtualisation.libvirtd = {
            enable = true;
            qemu.swtpm.enable = true;
        };
        virtualisation.spiceUSBRedirection.enable = true;
        users.users.${config.my.user}.extraGroups = [ "libvirtd" ];
    };
}
