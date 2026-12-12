{ pkgs, ... }:

{
  services = {
    devmon.enable = true;
    gvfs = {
      enable = true;
      package = pkgs.gnome.gvfs.overrideAttrs (oldAttrs: {
        mesonFlags = (oldAttrs.mesonFlags or [ ]) ++ [ "-Dafp=true" ];
      });
    };
    udisks2.enable = true;

    libinput.enable = true;
    openssh.enable = true;
    greenclip.enable = true;

    acpid.enable = true;
    fwupd.enable = true;
  };
}
