{
  am2r-autopatcher-src,
  am2r-unwrapped,
  buildFHSEnv,
}:
buildFHSEnv {
  pname = "am2r";
  version = "${am2r-unwrapped.version}";

  multiArch = true;

  multiPkgs =
    pkgs: with pkgs; [
      libglvnd
      libx11
      openal
    ];

  # Set path to required libraries
  profile = ''
    export LD_LIBRARY_PATH="${am2r-autopatcher-src}/data/AM2R.AppDir/usr/lib32:$LD_LIBRARY_PATH"
  '';

  runScript = "${am2r-unwrapped}/bin/am2r";

  extraInstallCommands = ''
    cp -r ${am2r-unwrapped}/share $out/share
  '';
}
