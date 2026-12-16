# Lo básico de cualquier PC: arranque, idioma y teclado, red, bluetooth y usuario.
{ ... }: {
  flake.nixosModules.sistema-base = { config, lib, pkgs, ... }: {
    # ── Arranque ──────────────────────────────────────────────
    boot.loader.systemd-boot.enable = true;
    boot.loader.systemd-boot.configurationLimit = 10;
    boot.loader.efi.canTouchEfiVariables = true;
    # Kernel más reciente por defecto (extras-nvidia lo cambia al estable)
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

    # ── Idioma, hora y teclado ────────────────────────────────
    time.timeZone = "Europe/Madrid";

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "es_ES.UTF-8";
      LC_IDENTIFICATION = "es_ES.UTF-8";
      LC_MEASUREMENT = "es_ES.UTF-8";
      LC_MONETARY = "es_ES.UTF-8";
      LC_NAME = "es_ES.UTF-8";
      LC_NUMERIC = "es_ES.UTF-8";
      LC_PAPER = "es_ES.UTF-8";
      LC_TELEPHONE = "es_ES.UTF-8";
      LC_TIME = "es_ES.UTF-8";
    };

    services.xserver.xkb = {
      layout = "es";
      variant = "";
    };

    console.keyMap = "es";

    # ── Red ───────────────────────────────────────────────────
    networking.networkmanager.enable = true;

    # ── Bluetooth ─────────────────────────────────────────────
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    # ── Usuario ───────────────────────────────────────────────
    users.users.${config.my.user} = {
      isNormalUser = true;
      description = "Eneko Tirador";
      shell = pkgs.zsh;   # zsh para todo: Consola, SSH, TTY
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      packages = with pkgs; [ ];
    };
  };
}
