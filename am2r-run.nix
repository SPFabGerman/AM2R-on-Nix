{
  buildFHSEnv,
  writeShellScript,
}:
buildFHSEnv {
  name = "am2r-run";

  multiArch = true;

  multiPkgs =
    pkgs: with pkgs; [
      libx11
      libglvnd
      openal
    ];

  runScript = writeShellScript "am2r-run" ''
    exec -- "$1" "$@"
    '';
}
