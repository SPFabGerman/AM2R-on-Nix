{
  am2r-autopatcher-src,
  buildFHSEnv,
  writeShellScript,
}:
(buildFHSEnv {
  name = "am2r-devshell";

  multiArch = true;

  targetPkgs =
    pkgs: with pkgs; [
      jre
      unzip
      xdelta
    ];

  multiPkgs =
    pkgs: with pkgs; [
      libx11
      libglvnd
      openal
    ];

  profile = ''
    export LD_LIBRARY_PATH="${am2r-autopatcher-src}/data/AM2R.AppDir/usr/lib32:$LD_LIBRARY_PATH"
  '';
}).env
