# ══════════════════════════════════════════════════════════════
#  Hosts
#  Each folder here is a PC. The folder name is the one used by
#  `nixos-rebuild --flake .#<name>`. To add one: install.sh.
# ══════════════════════════════════════════════════════════════
{ self, inputs, lib, ... }:
let
  folders = lib.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./.));
in {
  flake.nixosConfigurations = lib.genAttrs folders (name:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        self.nixosModules."host-${name}"
        { my.flakeName = name; }
      ];
    });
}
