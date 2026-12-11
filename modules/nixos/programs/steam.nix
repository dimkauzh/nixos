{ pkgs, ... }:

{
  programs = {
    gamescope.enable = true;
    steam = {
      enable = true;
      protontricks.enable = true;
      extraCompatPackages = with pkgs; [
        proton-cachyos-bin_edge
        proton-ge-bin_edge
      ];
    };
  };
}
