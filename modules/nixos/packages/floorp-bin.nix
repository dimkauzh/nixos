{
  lib,
  stdenv,
  fetchurl,
  wrapGAppsHook3,
  autoPatchelfHook,
  alsa-lib,
  curl,
  dbus-glib,
  gtk3,
  libXtst,
  libva,
  pciutils,
  pipewire,
  adwaita-icon-theme,
  patchelfUnstable,
  undmg,
  writeText,
  version,
  sources,
}:
let
  binaryName = "floorp";
  policiesJson = writeText "floorp-policies.json" (
    builtins.toJSON {
      policies.DisableAppUpdate = true;
    }
  );
in
stdenv.mkDerivation (finalAttrs: {
  pname = "floorp-bin-unwrapped";
  inherit version;

  src = fetchurl {
    inherit (sources.${stdenv.hostPlatform.system}) url sha256;
  };

  sourceRoot = lib.optional stdenv.hostPlatform.isDarwin ".";

  nativeBuildInputs = [
    wrapGAppsHook3
  ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
    autoPatchelfHook
    patchelfUnstable
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];

  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
    gtk3
    adwaita-icon-theme
    alsa-lib
    dbus-glib
    libXtst
  ];

  runtimeDependencies = [
    curl
    pciutils
  ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ libva.out ];

  appendRunpaths = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "${pipewire}/lib" ];

  # Firefox uses "relrhack" to manually process relocations from a fixed offset.
  patchelfFlags = [ "--no-clobber-old-sections" ];
  dontFixup = stdenv.hostPlatform.isDarwin;

  installPhase = ''
    runHook preInstall
  ''
  + (
    if stdenv.hostPlatform.isDarwin then
      ''
        rm -v \
          Floorp.app/Contents/Resources/updater.ini \
          Floorp.app/Contents/Library/LaunchServices/org.mozilla.updater
        rm -rvf Floorp.app/Contents/MacOS/updater.app

        mkdir -p $out/Applications
        mv Floorp.app $out/Applications/
      ''
    else
      ''
        rm -v updater icons/updater.png updater.ini update-settings.ini

        mkdir -p "$prefix/lib" "$prefix/bin"
        cp -r . "$prefix/lib/floorp-bin-${finalAttrs.version}"
        ln -s "$prefix/lib/floorp-bin-${finalAttrs.version}/floorp" "$out/bin/${binaryName}"

        mkdir -p "$out/lib/floorp-bin-${finalAttrs.version}/distribution"
        ln -s ${policiesJson} "$out/lib/floorp-bin-${finalAttrs.version}/distribution/policies.json"
      ''
  )
  + ''
    runHook postInstall
  '';

  passthru = {
    inherit binaryName;
    applicationName = "Floorp";
    libName = "floorp-bin-${finalAttrs.version}";
    withFFmpeg = true;
    withPipewire = true;
    gssSupport = true;
    inherit gtk3;
  };

  meta = {
    changelog = "https://blog.floorp.app/en/release/${finalAttrs.version}.html";
    description = "Fork of Firefox that seeks balance between versatility, privacy and web openness";
    homepage = "https://floorp.app/";
    license = with lib.licenses; [
      mpl20
      mit
    ];
    platforms = builtins.attrNames sources;
    hydraPlatforms = [ ];
    mainProgram = "floorp";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
})
