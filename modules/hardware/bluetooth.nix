# Bluetooth (widget de la barra de Noctalia)
{ ... }: {
  flake.nixosModules.hardware-bluetooth = { ... }: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };
}
