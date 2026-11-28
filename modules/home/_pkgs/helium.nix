{ appimageTools, fetchurl }:

let
  pname = "helium";
  version = "0.22.5.1";
  src = fetchurl {
    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
    hash = "sha256-l1vGVHSlvx1BDDa50OkUEjy+ZgkwQ8Ho213IaNNiOVU=";
  };
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    mkdir -p $out/share/applications
    cp ${contents}/*.desktop $out/share/applications/ || true
    sed -i 's|^Exec=[^ ]*|Exec=helium|' $out/share/applications/*.desktop || true
    cp -r ${contents}/usr/share/icons $out/share/ 2>/dev/null || true
  '';
}
