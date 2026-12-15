{ pkgs }:

pkgs.stdenv.mkDerivation rec {
  pname = "safe-exam-browser";
  version = "0.6.1";

  src = pkgs.fetchFromGitHub {
    owner = "Jvr2022";
    repo = "seb-linux";
    rev = "354838fe49704cad599ef1f1b7db37a8414fd30d";
    hash = "sha256-6UszCIlpcgIj/xAYRVrndVJG4MHyZPH8DaP5rMSkOdw=";
  };

  nativeBuildInputs = with pkgs; [
    cmake
    ninja
    pkg-config
    qt6.wrapQtAppsHook
  ];

  buildInputs = with pkgs; [
    libsecret
    openssl
    qt6.qtbase
    qt6.qtwebchannel
    qt6.qtwebengine
    zlib
  ];

  cmakeFlags = [
    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
    "-DSEB_FORCE_QTWEBENGINE=ON"
  ];

  meta = with pkgs.lib; {
    description = "Community-built native Linux implementation of Safe Exam Browser";
    homepage = "https://github.com/Jvr2022/seb-linux";
    license = licenses.mpl20;
    mainProgram = "safe-exam-browser";
    platforms = [ "x86_64-linux" ];
  };
}
