{
  am2r-autopatcher-src,
  am2r-files,
  buildFHSEnv,
  makeDesktopItem,
  writeShellScript,
}:
let
  desktopItem = makeDesktopItem {
    name = "am2r";
    desktopName = "AM2R";
    comment = "Another Metroid 2 Remake (Community Edition)";
    exec = "am2r";
    icon = "am2r";
    categories = [ "Game" ];
  };
in
buildFHSEnv {
  pname = "am2r";
  version = "${am2r-files.version}";

  multiArch = true;

  multiPkgs =
    pkgs: with pkgs; [
      libglvnd
      libx11
      openal
    ];

  profile = ''
    export LD_LIBRARY_PATH="${am2r-autopatcher-src}/data/AM2R.AppDir/usr/lib32:$LD_LIBRARY_PATH"
  '';

  runScript = "${am2r-files}/runner";

  extraInstallCommands = ''
    mkdir -p $out/share/applications $out/share/icons/hicolor/72x72/apps
    cp ${am2r-autopatcher-src}/data/AM2R.AppDir/usr/share/icons/hicolor/72x72/apps/icon.png $out/share/icons/hicolor/72x72/apps/am2r.png
    cp ${desktopItem}/share/applications/am2r.desktop $out/share/applications/
  '';
}
