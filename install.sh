#!/usr/bin/env bash
# Interactive installer for eko's NixOS config on a new PC.
# Usage:  bash install.sh [--no-build] [--no-dotfiles] [-h]
set -uo pipefail

R=$'\e[31m'; G=$'\e[32m'; Y=$'\e[33m'; B=$'\e[34m'; N=$'\e[0m'
info(){ echo "${B}==>${N} $*"; }
ok(){   echo "${G} ✔${N} $*"; }
warn(){ echo "${Y} !${N} $*"; }
die(){  echo "${R} ✘ $*${N}" >&2; exit 1; }
ask(){  # ask "question" "default" -> REPLY_V
  local d="${2:-}" a
  read -r -p "$1${d:+ [$d]}: " a || a=""
  REPLY_V="${a:-$d}"
}
confirm(){ # confirm "question" y|n
  local d="${2:-y}" a
  read -r -p "$1 [$( [ "$d" = y ] && echo Y/n || echo y/N )]: " a || a=""
  a="${a:-$d}"; [[ "$a" =~ ^[sSyY] ]]
}

DO_BUILD=1; DO_DOTS=1
for a in "$@"; do case "$a" in
  --no-build) DO_BUILD=0;; --no-dotfiles) DO_DOTS=0;;
  -h|--help) sed -n '2,3p' "$0"; exit 0;;
  *) die "Unknown option: $a";; esac; done

TEST="${INSTALL_TEST:-}"

# ---------- checks ----------
[ "$(id -u)" -ne 0 ] || [ -n "$TEST" ] || die "Don't run it as root; use your user (it will ask for sudo when needed)."
if [ -z "$TEST" ]; then
  [ -e /etc/NIXOS ] || die "This is not NixOS."
fi
if ! command -v git >/dev/null 2>&1; then
  [ -z "${INSTALL_REEXEC:-}" ] || die "Could not get git."
  info "git is missing, reopening the script inside nix-shell -p git..."
  INSTALL_REEXEC=1 exec nix-shell -p git --run "bash '$0' $*"
fi

# ---------- git ----------
setup_git(){
  info "git setup"
  local n e
  n="$(git config --global user.name || true)"; e="$(git config --global user.email || true)"
  if [ -z "$n" ]; then ask "Name for commits" "Eneko Tirador"; git config --global user.name "$REPLY_V"; fi
  if [ -z "$e" ]; then ask "Email for commits" ""; [ -n "$REPLY_V" ] && git config --global user.email "$REPLY_V"; fi
  if ! git config --global credential.helper >/dev/null; then
    echo "  To push to GitHub you need a token (keep it in your password manager)."
    echo "  1) cache (kept in memory for 8h, safer)"
    echo "  2) store (saved as plain text in ~/.git-credentials)"
    echo "  3) none"
    ask "Option" "1"
    case "$REPLY_V" in
      1) git config --global credential.helper 'cache --timeout=28800';;
      2) git config --global credential.helper store;;
    esac
  fi
  ok "git ready"
}

# ---------- repo ----------
locate_repo(){
  local here; here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  if [ -f "$here/flake.nix" ]; then REPO="$here"
  elif [ -f "$HOME/myNixOS/flake.nix" ]; then REPO="$HOME/myNixOS"
  else
    ask "GitHub repo URL to clone (https://github.com/user/repo)" ""
    [ -n "$REPLY_V" ] || die "I need a repo."
    git clone "$REPLY_V" "$HOME/myNixOS" || die "Clone failed (token/URL?)."
    REPO="$HOME/myNixOS"
  fi
  [ -d "$REPO/modules" ] || die "$REPO doesn't look like the config (modules/ is missing)."
  cd "$REPO" || die "Can't enter $REPO"
  git rev-parse --git-dir >/dev/null 2>&1 || die "$REPO is not a git repo (flakes need git)."
  ok "Repo: $REPO"
}

# ---------- new host ----------
create_host(){
  info "New host"
  while :; do
    ask "Host ID (lowercase/dashes, e.g. sobremesa)" ""
    [[ "$REPLY_V" =~ ^[a-z][a-z0-9-]*$ ]] && break
    warn "Invalid ID."
  done
  HOST="$REPLY_V"; HDIR="modules/hosts/$HOST"
  if [ -d "$HDIR" ]; then
    confirm "$HDIR already exists. Reuse it without regenerating?" y && { ok "Reusing $HDIR"; return; }
    confirm "Overwrite?" n || die "Cancelled."
  fi
  ask "Machine hostname" "Eko$(echo "${HOST:0:1}" | tr a-z A-Z)${HOST:1}"; HNAME="$REPLY_V"

  SV="26.05"
  if [ -r /etc/nixos/configuration.nix ]; then
    d="$(grep -oP 'stateVersion\s*=\s*"\K[^"]+' /etc/nixos/configuration.nix | head -1 || true)"
    [ -n "$d" ] && SV="$d"
  fi
  ask "system.stateVersion (the install one, never change it later!)" "$SV"; SV="$REPLY_V"

  GPU="$(lspci 2>/dev/null | grep -iE 'vga|3d' || true)"
  [ -n "$GPU" ] && echo "  Detected GPU: $GPU"
  NV=n; echo "$GPU" | grep -qi nvidia && NV=y
  USE_NV=0; confirm "Use the Nvidia driver (extras-nvidia module)?" "$NV" && USE_NV=1
  USE_GAME=0; confirm "Install the gaming module (Steam, gamemode, gamescope)?" n && USE_GAME=1

  # extra disks
  DISKS=""
  if [ -z "$TEST" ] && command -v lsblk >/dev/null && confirm "Mount extra disks (e.g. a games disk)?" n; then
    lsblk -f
    while :; do
      ask "Disk UUID (empty to finish)" ""
      [ -z "$REPLY_V" ] && break
      u="$REPLY_V"; ask "Filesystem type" "btrfs"; t="$REPLY_V"
      ask "Mount point" "/mnt/juegos"; m="$REPLY_V"
      DISKS+="    fileSystems.\"$m\" = { device = \"/dev/disk/by-uuid/$u\"; fsType = \"$t\"; options = [ \"nofail\" ]; };"$'\n'
    done
  fi

  mkdir -p "$HDIR"

  # hardware.nix (wrapped as a flake-parts module)
  if [ -n "$TEST" ]; then
    HW='{ config, lib, pkgs, modulesPath, ... }: { }'
  else
    HW="$(nixos-generate-config --show-hardware-config)" || die "nixos-generate-config failed."
  fi
  { echo "{ ... }: {"; echo "  flake.nixosModules.host-$HOST ="; echo "$HW"; echo "  ;"; echo "}"; } > "$HDIR/hardware.nix"

  # fastfetch logo (my.fastfetchLogo needs it)
  if [ ! -f "$HDIR/fastfetch-logo.webp" ]; then
    ask "Fastfetch image (path to a .webp; empty = the laptop one)" ""
    cp "${REPLY_V:-modules/hosts/portatil/fastfetch-logo.webp}" "$HDIR/fastfetch-logo.webp" \
      || die "Could not copy the fastfetch image."
  fi

  # default.nix (same shape as sobremesa/portatil: profile + extras).
  # modules/hosts/hosts.nix creates the nixosConfiguration from the folder.
  local nv="" game=""
  [ $USE_NV = 1 ]   && nv="      self.nixosModules.extras-nvidia"$'\n'
  [ $USE_GAME = 1 ] && game="      self.nixosModules.extras-gaming"$'\n'
  cat > "$HDIR/default.nix" <<NIX
{ self, ... }: {
  flake.nixosModules.host-$HOST = { ... }: {
    imports = [
      # System + desktop + common apps
      self.nixosModules.profile-workstation
${nv}${game}    ];

    networking.hostName = "$HNAME";

    my.fastfetchLogo = ./fastfetch-logo.webp;
    # my.wallpaper = ./wallpaper.jpg;   # desktop wallpaper (copy the image to this folder)
${DISKS}
    system.stateVersion = "$SV"; # do NOT change
  };
}
NIX

  # don't commit build results
  grep -qxF result .gitignore 2>/dev/null || echo result >> .gitignore
  git add -A
  ok "Host '$HOST' created in $HDIR and added to git"
}

# ---------- build ----------
build_and_apply(){
  [ $DO_BUILD = 1 ] || { warn "Skipping build (--no-build)."; return; }
  [ -z "$TEST" ] || { info "(test) skipping nixos-rebuild"; return; }
  info "Checking the config (build, not activated)..."
  sudo nixos-rebuild build --flake ".#$HOST" || die "Build failed. Fix the error and run again (it reuses the existing host)."
  ok "Build OK"
  echo "  1) boot   (applied on reboot, safest)"
  echo "  2) switch (applied now)"
  echo "  3) nothing"
  ask "Option" "1"
  case "$REPLY_V" in
    1) sudo nixos-rebuild boot   --flake ".#$HOST" && NEED_REBOOT=1;;
    2) sudo nixos-rebuild switch --flake ".#$HOST";;
  esac
}

# ---------- dotfiles ----------
# zsh, starship, git, vim, fastfetch and GNOME settings are managed by
# Home Manager (modules/home/*.nix): applied by nixos-rebuild itself.
install_dotfiles(){
  [ $DO_DOTS = 1 ] || return 0
  mkdir -p "$HOME/Pictures/Screenshots"
}

# ---------- commit / push ----------
publish(){
  git diff --cached --quiet && return 0
  confirm "Commit the new host?" y || return 0
  git commit -m "Add host $HOST" -q && ok "Committed"
  if [ -z "$TEST" ] && git remote | grep -q . && confirm "Push to GitHub?" n; then
    git push || warn "Push failed (check the token)."
  fi
}

# ---------- main ----------
NEED_REBOOT=0
echo "${B}eko's NixOS config installer${N}"
setup_git
locate_repo
create_host
build_and_apply
install_dotfiles
publish

echo
ok "Done."
cat <<MSG
Remember to do by hand:
  • Monitors: arrange them in GNOME Settings > Displays.
  • Steam: add your games disk in Steam > Settings > Storage.
  • Next changes:  rebuild
MSG
if [ "$NEED_REBOOT" = 1 ] && [ -z "$TEST" ] && confirm "Reboot now?" n; then sudo reboot; fi
