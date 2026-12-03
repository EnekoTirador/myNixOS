# myNixOS

Config de NixOS de mis PCs (flake + flake-parts + import-tree).
Cualquier `.nix` dentro de `modules/` se carga solo: no hay que registrarlo en ningún sitio.

## Dónde se edita cada cosa

| Quiero cambiar…                         | Archivo                                         |
|-----------------------------------------|-------------------------------------------------|
| Algo SOLO de un PC (monitores, discos, tema de login, extras) | `modules/hosts/<pc>/default.nix` |
| Hardware detectado de un PC             | `modules/hosts/<pc>/hardware.nix` (generado)    |
| Apps instaladas en todos los PCs        | `modules/apps/<categoría>.nix`                  |
| Qué grupos de apps lleva cada PC        | `modules/profiles/*.nix` (común) o el host      |
| Atajos, input y aspecto de niri         | `modules/desktop/niri.nix`                      |
| Cursor y fuente (tema y tamaño)         | `modules/desktop/theming.nix`                   |
| Barra/launcher (Noctalia)               | `modules/desktop/noctalia.toml`                 |
| Pantalla de login                       | `modules/desktop/sddm.nix` + `my.sddm*` en el host |
| Arranque, idioma, red, ajustes de Nix   | `modules/core/*.nix`                            |
| Nvidia, bluetooth                       | `modules/hardware/*.nix`                        |
| Docker, máquinas virtuales              | `modules/services/*.nix`                        |
| Dotfiles (zsh, foot, git, vim…)         | `modules/home/*.nix` y `modules/home/files/`    |
| Opciones propias `my.*`                 | `modules/options.nix`                           |

## PCs

| Carpeta     | Hostname     | Extras                                   |
|-------------|--------------|------------------------------------------|
| `portatil`  | EkoPortatil  | —                                        |
| `sobremesa` | EkoSobremesa | Nvidia, gaming, virt-manager, 3 monitores |

Añadir un PC: `bash install.sh` en el PC nuevo (crea `modules/hosts/<pc>/`).
`modules/hosts/hosts.nix` convierte cada carpeta en una config del flake.

## Comandos

- `rebuild` → aplica la config de este PC.
- `nix flake check` → comprueba que todo evalúa antes de aplicar.
- `nix flake update` → actualiza nixpkgs y demás (luego `rebuild`).
