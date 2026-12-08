# myNixOS

Config de NixOS de mis PCs (flake + flake-parts + import-tree).
Cualquier `.nix` dentro de `modules/` se carga solo: no hay que registrarlo en ningún sitio.

## Dónde se edita cada cosa

| Quiero cambiar…                         | Archivo                                         |
|-----------------------------------------|-------------------------------------------------|
| Algo SOLO de un PC (monitores, discos, tema de login, extras) | `modules/hosts/<pc>/default.nix` |
| Hardware detectado de un PC             | `modules/hosts/<pc>/hardware.nix` (generado)    |
| Arranque, idioma, teclado, red, usuario | `modules/system/base.nix`                       |
| Ajustes de Nix (gc, unfree, nix-ld…)    | `modules/system/nix.nix`                        |
| Zsh y herramientas de terminal/sistema  | `modules/apps/terminal.nix`                     |
| Apps gráficas (navegador, multimedia, ofimática…) | `modules/apps/escritorio.nix`         |
| Programación y Docker                   | `modules/apps/dev.nix`                          |
| Nvidia, gaming, máquinas virtuales      | `modules/extras/*.nix` (cada PC los importa en su default.nix) |
| Qué lleva cada PC (perfiles)            | `modules/profiles.nix`                          |
| Atajos, input y aspecto de niri         | `modules/desktop/niri.nix`                      |
| Cursor, fuente y bluetooth              | `modules/desktop/entorno.nix`                   |
| Gestor de archivos (Luciole), portales, pendrives | `modules/desktop/archivos.nix`        |
| Barra/launcher (Noctalia)               | `modules/desktop/noctalia*.toml` (cuál se usa: `estilo` en `noctalia.nix`) |
| Pantalla de login                       | `modules/desktop/sddm.nix` + `my.sddm*` en el host |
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
