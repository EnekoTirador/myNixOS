# myNixOS

Config de NixOS de mis PCs: GNOME, rama estable de NixOS (26.11) y Home Manager.
Cualquier `.nix` dentro de `modules/` se carga solo: no hay que registrarlo en ningún sitio.

## Cómo está organizado

```
modules/
├── perfiles.nix          qué lleva cada PC (base, escritorio, apps)
├── opciones.nix          opciones propias my.* (usuario, logo, fondo, tema)
├── sistemas.nix          arquitecturas del flake
├── sistema/              lo básico de cualquier PC
│   ├── base.nix            arranque, idioma, teclado, red, bluetooth, usuario
│   └── nix.nix             flakes, limpieza automática, nix-ld, unfree
├── escritorio/           lo gráfico
│   ├── gnome.nix           GNOME + GDM, apps de GNOME que se quitan, extensiones
│   ├── apariencia.nix      cursor y fuente de todo el sistema
│   └── archivos.nix        Luciole, papelera, pendrives
├── apps/                 programas del sistema
│   ├── terminal.nix        zsh y herramientas de terminal
│   ├── graficas.nix        navegador, multimedia, ofimática…
│   └── programacion.nix    editores, compiladores, git, Docker
├── extras/               solo en los PCs que los importan
│   ├── nvidia.nix
│   ├── juegos.nix          Steam, Flatpak, gamemode, gamescope
│   └── maquinas-virtuales.nix
├── usuario/              tu /home (Home Manager)
│   ├── gnome.nix           ajustes de GNOME: fondo, cursor, teclado, extensiones
│   ├── shell.nix           zsh + starship + función rebuild
│   ├── git.nix · vim.nix · fastfetch.nix
│   └── files/              dotfiles tal cual (vimrc, starship.toml…)
└── equipos/              un PC por carpeta
    ├── sobremesa/          default.nix, hardware.nix, fondo, logo
    └── portatil/
```

## Dónde se edita cada cosa

| Quiero cambiar…                                  | Archivo                               |
|--------------------------------------------------|---------------------------------------|
| Algo SOLO de un PC (discos, fondo, extras)        | `modules/equipos/<pc>/default.nix`    |
| Hardware detectado de un PC                       | `modules/equipos/<pc>/hardware.nix` (generado) |
| Instalar o quitar un programa                     | `modules/apps/*.nix`                  |
| Quitar o recuperar apps de GNOME                  | `modules/escritorio/gnome.nix`        |
| Ajustes de GNOME (tema oscuro, botones, touchpad) | `modules/usuario/gnome.nix`           |
| Cursor y fuente                                   | `modules/escritorio/apariencia.nix`   |
| Arranque, idioma, red, usuario                    | `modules/sistema/base.nix`            |
| Qué lleva cada PC                                 | `modules/perfiles.nix`                |

## PCs

| Carpeta     | Hostname     | Extras                                    |
|-------------|--------------|-------------------------------------------|
| `portatil`  | EkoPortatil  | —                                         |
| `sobremesa` | EkoSobremesa | Nvidia, juegos, máquinas virtuales        |

Añadir un PC: `bash install.sh` en el PC nuevo (crea `modules/equipos/<pc>/`).

## Comandos

- `rebuild` → aplica la config de este PC.
- `nix flake check` → comprueba que todo evalúa antes de aplicar.
- `nix flake update` → actualiza paquetes dentro de la versión estable (luego `rebuild`).
- Pasar a la siguiente versión estable (cada mayo y noviembre): cambiar `26.11` en
  `flake.nix` (nixpkgs y home-manager), `nix flake update` y `rebuild`.
