# myNixOS

NixOS config for my PCs: GNOME, stable NixOS (26.11) and Home Manager.
Every `.nix` file inside `modules/` is loaded automatically: no need to register it anywhere.

## Layout

```
flake.nix                 inputs: NixOS 26.11, Home Manager, flake-parts
modules/
├── profiles.nix          what each PC gets
├── options.nix           custom my.* options (user, logo, wallpaper, theme)
├── systems.nix           x86_64-linux
├── system/
│   ├── base.nix            boot, language, keyboard, user
│   └── nix.nix             flakes, automatic cleanup, unfree
├── desktop/
│   ├── gnome.nix           GNOME + GDM, removed GNOME apps, extensions
│   └── theme.nix           cursor and font
├── apps/
│   ├── terminal.nix        zsh and terminal tools
│   ├── gui.nix             Firefox, Vesktop, OBS, LibreOffice
│   └── dev.nix             VS Code, vim, git, Docker…
├── extras/               only on the PCs that import them
│   ├── nvidia.nix
│   ├── gaming.nix          Steam, gamemode, gamescope, Flatpak
│   └── vms.nix             virt-manager
├── home/                 your /home (Home Manager)
│   ├── home-manager.nix
│   ├── gnome.nix           wallpaper, dark theme, keyboard, touchpad, extensions
│   ├── shell.nix           zsh, starship and `rebuild`
│   ├── vim.nix · git.nix · fastfetch.nix
│   └── files/              dotfiles as-is (vimrc, starship.toml, fastfetch)
└── hosts/                one PC per folder
    ├── sobremesa/          default.nix, hardware.nix, wallpaper, logo
    └── portatil/
```

## Where to change things

| I want to change…                                 | File                                 |
|---------------------------------------------------|--------------------------------------|
| Something ONLY for one PC (disks, wallpaper, extras) | `modules/hosts/<pc>/default.nix`  |
| Detected hardware of a PC                         | `modules/hosts/<pc>/hardware.nix` (generated) |
| Install or remove a program                       | `modules/apps/*.nix`                 |
| Remove or bring back GNOME apps                   | `modules/desktop/gnome.nix`          |
| GNOME settings (theme, buttons, touchpad, wallpaper) | `modules/home/gnome.nix`          |
| Cursor and font                                   | `modules/desktop/theme.nix`          |
| Boot, language, keyboard, user                    | `modules/system/base.nix`            |
| What each PC gets                                 | `modules/profiles.nix`               |

## PCs

| Folder      | Hostname     | Extras                         |
|-------------|--------------|--------------------------------|
| `portatil`  | EkoPortatil  | —                              |
| `sobremesa` | EkoSobremesa | Nvidia, gaming, VMs            |

Add a PC: run `bash install.sh` on the new PC (creates `modules/hosts/<pc>/`).

## Commands

- `rebuild` → apply this PC's config.
- `nix flake check` → check everything evaluates before applying.
- `nix flake update` → update packages within the stable release (then `rebuild`).
- Move to the next stable release (every May and November): change `26.11` in
  `flake.nix` (nixpkgs and home-manager), `nix flake update` and `rebuild`.
