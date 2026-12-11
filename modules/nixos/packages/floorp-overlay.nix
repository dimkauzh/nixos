{ inputs }:

final: prev:
let
  floorpSources = builtins.fromJSON (builtins.readFile "${inputs.floorp}/sources.json");
  natsumiSources = builtins.fromJSON (builtins.readFile "${inputs.floorp}/natsumi-sources.json");
in
{
  floorp-bin-unwrapped = final.callPackage ./floorp-bin.nix {
    inherit (floorpSources) version;
    sources = floorpSources.sources;
  };

  floorp-bin =
    (final.wrapFirefox.override {
      ffmpeg_8 = final.ffmpeg_8-full;
      ffmpeg_9 = final.ffmpeg_9-full;
    })
      final.floorp-bin-unwrapped
      {
        pname = "floorp-bin";
        extraPrefs = ''
          pref("media.ffmpeg.vaapi.enabled", true);
          pref("media.hardware-video-decoding.enabled", true);
          pref("gfx.webrender.all", true);
        '';
      };

  fx-autoconfig-source = final.stdenvNoCC.mkDerivation {
    pname = "fx-autoconfig-source";
    version = natsumiSources.fx-autoconfig.rev;
    src = final.fetchurl {
      url = natsumiSources.fx-autoconfig.url;
      sha256 = natsumiSources.fx-autoconfig.sha256;
    };
    dontBuild = true;
    installPhase = ''
      mkdir -p "$out"
      cp -r . "$out/"
    '';
  };

  floorp-bin-natsumi = final.floorp-bin.override (old: {
    extraPrefsFiles = (old.extraPrefsFiles or [ ]) ++ [
      "${final.fx-autoconfig-source}/program/config.js"
    ];
  });
}
