{ inputs, ... }:

{
  nixpkgs.overlays = [
    inputs.niri.overlays.niri
    inputs.nix-cachyos-kernel.overlays.pinned
    inputs.floorp.overlays.default

    (final: prev: {
      gruvbox-wallpapers = import ./wallpapers.nix { pkgs = final; };
      v-analyzer = import ./v-analyzer.nix { pkgs = final; };
      tartarus = import ./tartarus.nix { pkgs = final; };
      trigger-unstable = import ./trigger-unstable.nix { pkgs = final; };
      extract-xiso = import ./extract-xiso.nix { pkgs = final; };
      nfsu2desktop = import ./nfsu2desktop.nix { pkgs = final; };
      safe-exam-browser = import ./safe-exam-browser.nix { pkgs = final; };

      fuckingnode = inputs.fuckingnode.packages."${final.stdenv.hostPlatform.system}".default;
      kopuz = inputs.kopuz.packages.${final.stdenv.hostPlatform.system}.default;

      neovim = inputs.nvim-config.packages.${final.stdenv.hostPlatform.system}.default;
      polybar = prev.polybar.override {
        pulseSupport = true;
        i3Support = true;
      };
      xwayland-satellite = prev.xwayland-satellite.override { withSystemd = true; };
      elegant-sddm = prev.elegant-sddm.override {
        themeConfig.General = {
          background = "${./assets/sddm-background.png}";
        };
      };
      rofi-power-menu = prev.rofi-power-menu.overrideAttrs (oldAttrs: {
        patches = oldAttrs.patches or [ ] ++ [ ./assets/rofi-power-menu.patch ];
      });
    })
  ];
}
