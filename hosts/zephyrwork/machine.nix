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
      useDefaultRules = lib.mkForce true;
      enableGnomeKeyring = true;
      rules = {
        auth.login.enable = false;
        account.login.enable = false;
        password.login.enable = false;
        session.login.enable = false;
      };
    };
    login.fprintAuth = true;
  };

  networking = {
    hostName = lib.mkForce "zephyrwork";
    networkmanager.wifi.powersave = false;
  };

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
