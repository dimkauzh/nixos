{
  lib,
  system_version,
  unstable,
  ...
}:

{
  imports = [
    ./boot.nix
    ./packages.nix
    ./hardware/hardware.nix
  ];

  security.pam.services = {
    ly = {
      fprintAuth = false;
      rules = {
        auth.login.modulePath = lib.mkForce "ly-login";
        account.login.modulePath = lib.mkForce "ly-login";
        password.login.modulePath = lib.mkForce "ly-login";
        session.login.modulePath = lib.mkForce "ly-login";
      };
    };
    ly-login = {
      fprintAuth = false;
      enableGnomeKeyring = true;
      startSession = true;
    };
    login.fprintAuth = true;
  };

  networking = {
    hostName = lib.mkForce "zephyrwork";
    networkmanager.wifi.powersave = false;
  };

  systemd.tmpfiles.rules = [
    "w /sys/power/image_size - - - - 3221225472"
  ];

  services = {
    teamviewer = {
      enable = true;
      package = unstable.teamviewer;
    };

    power-profiles-daemon.enable = lib.mkForce false;

    fprintd = {
      enable = true;
      tod.enable = false;
    };
  };

  programs.artcraft = {
    enable = true;
    apps = [
      "photocraft"
      "lightcraft"
    ];
  };

  # ONLY MODIFY ON RELEASE
  system.stateVersion = system_version;
}
