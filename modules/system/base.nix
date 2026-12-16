# ══════════════════════════════════════════════════════════════
#  Base system
#  Boot, language, keyboard and user.
#  Network and bluetooth are enabled by GNOME (desktop/gnome.nix).
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.system-base = { config, lib, pkgs, ... }: {

    # ── Boot ──────────────────────────────────────────────────
    boot.loader.systemd-boot.enable = true;
    boot.loader.systemd-boot.configurationLimit = 10;   # entries in the boot menu
    boot.loader.efi.canTouchEfiVariables = true;

    # Latest kernel (extras/nvidia.nix switches it to the stable one)
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

    # ── Language and time ─────────────────────────────────────
    time.timeZone = "Europe/Madrid";

    # System in English, formats (dates, currency, units...) from Spain
    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = lib.genAttrs [
      "LC_ADDRESS" "LC_IDENTIFICATION" "LC_MEASUREMENT" "LC_MONETARY"
      "LC_NAME" "LC_NUMERIC" "LC_PAPER" "LC_TELEPHONE" "LC_TIME"
    ] (_: "es_ES.UTF-8");

    # ── Keyboard ──────────────────────────────────────────────
    services.xserver.xkb.layout = "es";   # login screen
    console.keyMap = "es";                # text consoles (TTY)

    # ── User ──────────────────────────────────────────────────
    users.users.${config.my.user} = {
      isNormalUser = true;
      description = "Eneko Tirador";
      shell = pkgs.zsh;
      extraGroups = [ "wheel" "networkmanager" ];
    };
  };
}
