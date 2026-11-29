{
  lib,
  writeShellScript,
  buildFHSEnv,
}:
buildFHSEnv {
  name = "am2r-run";

  multiArch = true;

  multiPkgs =
    pkgs: with pkgs; [
      (lib.getLib stdenv.cc.cc)
      libx11
      libxext
      libxrandr
      libxxf86vm
      curl
      libGLU
      libglvnd
      openal
      zlib
    ];

  runScript = writeShellScript "am2r-run" ''
    exec -- "$1" "$@"
    '';
}
