{
  am2r-autopatcher-src,
  am2r-files,
  buildFHSEnv,
  writeShellScript,
}:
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
}
