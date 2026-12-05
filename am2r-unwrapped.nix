{
  am2r-autopatcher-src,
  am2r-zip,
  lib,
  stdenvNoCC,
  unzip,
  xdelta,

  highQualityMusic ? true,
  patchOpenSSL ? false,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "am2r-unwrapped";
  version = "1.5.5";
  src = am2r-autopatcher-src;

  buildInputs = [
    unzip
    xdelta
  ];

  buildPhase = ''
    runHook preBuild

    mkdir -p build
    bash $src/patcher.sh --systemwide --prefix build --am2rzip ${am2r-zip} \
      ${lib.optionalString highQualityMusic "--hqmusic"} \
      ${lib.optionalString patchOpenSSL "--patchopenssl"}

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    cp -r build $out
    # Overwrite symlink to point to nix-store
    ln -sf $out/opt/am2r/runner $out/bin/am2r
    mv $out/share/icons/hicolor/72x72/apps/am2r.icon $out/share/icons/hicolor/72x72/apps/am2r.png
    # Fix executable path in desktop file
    substituteInPlace $out/share/applications/AM2R.desktop \
      --replace-fail "/build/source/build/opt/am2r/runner" "am2r"

    runHook postInstall
  '';
})
