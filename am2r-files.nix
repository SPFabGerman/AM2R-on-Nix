{
  am2r-autopatcher-src,
  am2r-zip,
  stdenvNoCC,
  unzip,
  xdelta,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "am2r-files";
  version = "1.5.5";
  src = am2r-autopatcher-src;

  buildInputs = [
    unzip
    xdelta
  ];

  buildPhase = ''
    runHook preBuild

    mkdir -p build
    bash $src/patcher.sh --hqmusic --prefix build --am2rzip ${am2r-zip}

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    cp -r build $out

    runHook postInstall
  '';
})
