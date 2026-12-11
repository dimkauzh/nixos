{ pkgs }:

let
  pname = "nfsu2desktop";
  version = "1.1.5";
  icon = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/DJTOMATO/nfsu2desktop/${version}/icon.png";
    hash = "sha256-t03DOsqiKzfon2rs3HAob/4nX8MQD2Z4s0xh7H8iWzQ=";
  };
  desktopItem = pkgs.makeDesktopItem {
    name = pname;
    desktopName = "Underground 2 Revived";
    genericName = "Need for Speed: Underground 2";
    comment = "Play Need for Speed: Underground 2 Revived";
    exec = pname;
    icon = pname;
    categories = [ "Game" ];
  };
in
pkgs.appimageTools.wrapType2 {
  inherit pname version;

  src = pkgs.fetchurl {
    url = "https://github.com/DJTOMATO/nfsu2desktop/releases/download/${version}/Underground.2.Revived-${version}-linux-x86_64.AppImage";
    hash = "sha256-F1GSZsJWTG0bcTs4sKv2/ZmTRgooDhu3We6Yt3F945E=";
  };

  extraInstallCommands = ''
    install -Dm444 ${desktopItem}/share/applications/${pname}.desktop \
      $out/share/applications/${pname}.desktop
    install -Dm444 ${icon} $out/share/icons/hicolor/512x512/apps/${pname}.png
  '';

  meta = with pkgs.lib; {
    description = "Unofficial desktop client for Need for Speed: Underground 2 Revived";
    homepage = "https://github.com/DJTOMATO/nfsu2desktop";
    license = licenses.gpl3Only;
    mainProgram = pname;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
  };
}
