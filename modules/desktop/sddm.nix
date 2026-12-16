# Pantalla de login (SDDM) con selector de tema.
#   my.sddmTheme = "catppuccin-mocha-mauve";          -> tema (sddm-preview sin argumentos = lista)
#   my.sddmBackground = ./sddm-fondo.jpg;             -> fondo propio (añadido a git)
#   my.sddmAstronautConfig = { PartialBlur = "false"; }; -> ajustes de temas astronaut-*
#   sddm-preview tema1 tema2 ...                      -> ver temas sin cerrar sesión
{ ... }: {
  flake.nixosModules.desktop-sddm = { config, lib, pkgs, ... }:
    let
      fondo = config.my.sddmBackground;
      hayFondo = fondo != null;

      ajustesAstronaut = config.my.sddmAstronautConfig
        // lib.optionalAttrs hayFondo { Background = "${fondo}"; };

      astronaut = variante: {
        package = pkgs.sddm-astronaut.override ({ embeddedTheme = variante; }
          // lib.optionalAttrs (ajustesAstronaut != { }) { themeConfig = ajustesAstronaut; });
        name = "sddm-astronaut-theme";
      };

      catppuccin = sabor: color: {
        package = pkgs.catppuccin-sddm.override {
          flavor = sabor;
          accent = color;
          font = config.my.theme.font.name;          # desktop/entorno.nix
          fontSize = toString config.my.theme.font.size;
          background = if hayFondo then "${fondo}" else null;
        };
        name = "catppuccin-${sabor}-${color}";
      };

      variantesAstronaut = [
        "astronaut" "black_hole" "cyberpunk" "hyprland_kath" "jake_the_dog"
        "japanese_aesthetic" "pixel_sakura" "pixel_sakura_static"
        "post-apocalyptic_hacker" "purple_leaves"
      ];
      saboresCatppuccin = [ "mocha" "macchiato" "frappe" "latte" ];
      coloresCatppuccin = [
        "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach"
        "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender"
      ];

      temas =
        lib.listToAttrs (map (v: lib.nameValuePair "astronaut-${v}" (astronaut v)) variantesAstronaut)
        // lib.listToAttrs (lib.concatMap (s:
             map (c: lib.nameValuePair "catppuccin-${s}-${c}" (catppuccin s c)) coloresCatppuccin
           ) saboresCatppuccin)
        // {
          elegant = {
            package = pkgs.elegant-sddm.override (lib.optionalAttrs hayFondo {
              themeConfig.General.background = "${fondo}";
            });
            name = "Elegant";
          };
          where-is-my = {
            package = pkgs.where-is-my-sddm-theme.override (lib.optionalAttrs hayFondo {
              themeConfig.General.background = "${fondo}";
            });
            name = "where_is_my_sddm_theme";
          };
        };

      tema = temas.${config.my.sddmTheme};

      sddmPreview = pkgs.writeShellApplication {
        name = "sddm-preview";
        runtimeInputs = [ config.nix.package pkgs.coreutils ];
        text = ''
          flake="/home/${config.my.user}/myNixOS"
          host="${config.my.flakeName}"

          carpeta() {
            case "$1" in
              ${lib.concatStringsSep "\n              " (lib.mapAttrsToList (n: t: "${n}) echo ${lib.escapeShellArg t.name} ;;") temas)}
              *) return 1 ;;
            esac
          }

          if [ "$#" -eq 0 ]; then
            echo "Uso: sddm-preview <tema> [<tema> ...]   (cierra la ventana para pasar al siguiente)"
            echo "Temas disponibles:"
            printf '  %s\n' ${lib.escapeShellArgs (lib.attrNames temas)}
            exit 0
          fi

          for t in "$@"; do
            if ! nombre="$(carpeta "$t")"; then
              echo "!! '$t' no es un tema válido. Ejecuta sddm-preview sin argumentos para ver la lista."
              continue
            fi
            echo "==> Preparando $t (la primera vez puede tardar un poco)..."
            expr="let
              f = builtins.getFlake \"path:$flake\";
              sys = f.nixosConfigurations.$host.extendModules { modules = [ { my.sddmTheme = \"$t\"; } ]; };
              cfg = sys.config.services.displayManager.sddm;
              greeter = cfg.package.override (old: { extraPackages = (old.extraPackages or [ ]) ++ cfg.extraPackages; });
              tema = builtins.head cfg.extraPackages;
            in sys.pkgs.runCommand \"sddm-preview\" { } \"mkdir \$out; ln -s \''${greeter} \$out/greeter; ln -s \''${tema} \$out/tema\""
            if ! out="$(nix build --no-link --print-out-paths --impure --expr "$expr")"; then
              echo "!! No se pudo preparar $t"
              continue
            fi
            echo "==> Mostrando $t. Cierra la ventana para continuar."
            "$out/greeter/bin/sddm-greeter-qt6" --test-mode --theme "$out/tema/share/sddm/themes/$nombre" || true
          done
        '';
      };
    in {
      options.my.sddmTheme = lib.mkOption {
        type = lib.types.enum (lib.attrNames temas);
        default = "astronaut-black_hole";
        description = "Tema de la pantalla de login SDDM.";
      };

      options.my.sddmBackground = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        description = "Imagen (o vídeo en astronaut) de fondo del login. null = el del tema.";
      };

      options.my.sddmAstronautConfig = lib.mkOption {
        type = lib.types.attrsOf lib.types.str;
        default = { };
        description = "Claves del .conf de astronaut a sobrescribir (solo temas astronaut-*).";
      };

      config = {
        services.xserver.enable = true;

        services.displayManager.sddm = {
          enable = true;
          wayland.enable = false;
          package = lib.mkDefault pkgs.kdePackages.sddm;   # mkDefault: Plasma también lo define (es el mismo)
          theme = tema.name;
          extraPackages = [ tema.package ];
        };

        environment.systemPackages = [ tema.package sddmPreview ];
      };
    };
}
