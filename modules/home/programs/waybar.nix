{
  pkgs,
  config,
  lib,
  ...
}:

{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    style = ../assets/waybar/style.css;
    settings = [
      {
        position = "top";
        layer = "top";

        modules-left = [
          "custom/launcher"
          "battery"
          "backlight"
          "wireplumber"
        ];

        modules-center = [
          "niri/workspaces"
        ];

        modules-right = [
          "tray"
          "cpu"
          "memory"
          "temperature"
          "clock"
        ];

        wireplumber = {
          tooltip = false;
          scroll-step = 5;
          format = "{icon} {volume}%";
          format-muted = "󰝟  {volume}%";
          on-click = "${lib.getExe pkgs.pwvucontrol} &";
          format-icons = {
            default = [
              ""
              " "
              "  "
            ];
          };
        };

        backlight = {
          tooltip = false;
          format = "  {}%";
          interval = 1;
          on-scroll-up = "${lib.getExe pkgs.brightnessctl} set 5%+";
          on-scroll-down = "${lib.getExe pkgs.brightnessctl} set 5%-";
        };

        battery = {
          interval = 2;
          states = {
            full = 100;
            good = 75;
            decent = 50;
            warning = 25;
            critical = 10;
          };
          format = "{icon}  {capacity}%";
          format-charging = "󱐋  {capacity}%";
          format-plugged = "  {capacity}%";
          format-time = "{H} h {M} min";
          format-alt = "{icon}  {time}";
          format-icons = [
            " "
            " "
            " "
            " "
            " "
          ];
        };

        clock = {
          tooltip = false;
          interval = 1;
          format = "  {:%H:%M}";
          format-alt = "  {:%H:%M:%S - %d/%m/%Y}";
        };

        tray = {
          icon-size = 22;
          show-passive-items = true;
          spacing = 10;
        };

        cpu = {
          interval = 3;
          format = "   {usage}%";
          max-length = 10;
          on-click = "${lib.getExe pkgs.kitty} -- ${lib.getExe pkgs.btop}";
        };

        memory = {
          interval = 3;
          format = "   {}%";
          max-length = 10;
        };

        temperature = {
          interval = 3;
          format = " {temperatureC}°C";
          hwmon-path = config.custom.hwmon;
        };

        "custom/launcher" = {
          format = " ";
          on-click = "${lib.getExe pkgs.rofi} -show drun -show-icons";
          on-click-right = "killall rofi";
        };

        "niri/workspaces" = {
          format = "  {icon}  ";
          on-click = "activate";
          format-icons = {
            "1" = "1";
            "2" = "2";
            "3" = "3";
            "4" = "4";
            "5" = "5";
            "6" = "6";
            "7" = "7";
            "8" = "8";
            "9" = "9";
            "10" = "10";
          };
          active = "";
          sort-by-name = true;
        };
      }
    ];
  };
}
