# ══════════════════════════════════════════════════════════════
#  Custom options (my.*)
#  Values that change from one PC to another. Each PC sets them in
#  hosts/<pc>/default.nix and the other modules read them.
# ══════════════════════════════════════════════════════════════
{ ... }: {
  flake.nixosModules.options = { lib, ... }:
    let
      option = type: description: lib.mkOption { inherit type description; };
    in {
      options.my = {
        user = lib.mkOption {
          type = lib.types.str;
          default = "eko";
          description = "Main user.";
        };

        # Set automatically: it's the PC's folder name (used by `rebuild`)
        flakeName = option lib.types.str "Name of this PC in the flake.";

        fastfetchLogo = option lib.types.path "Fastfetch image for this PC.";

        wallpaper = lib.mkOption {
          type = lib.types.nullOr lib.types.path;
          default = null;
          description = "Desktop wallpaper for this PC (null = GNOME's default).";
        };

        theme = {
          cursor = {
            name    = option lib.types.str     "Cursor theme.";
            package = option lib.types.package "Cursor package.";
            size    = option lib.types.int     "Cursor size.";
          };
          font = {
            name    = option lib.types.str     "Monospace font.";
            package = option lib.types.package "Font package.";
            size    = option lib.types.int     "Font size.";
          };
        };
      };
    };
}
