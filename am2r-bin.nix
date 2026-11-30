{
  am2r-autopatcher-src,
  am2r-files,
  am2r-run,
  writeShellApplication,
}:
writeShellApplication {
  name = "am2r";
  runtimeInputs = [
    am2r-run
  ];
  text = ''
    LD_LIBRARY_PATH="${am2r-autopatcher-src}/data/AM2R.AppDir/usr/lib32:$LD_LIBRARY_PATH" am2r-run ${am2r-files}/runner
  '';
}
