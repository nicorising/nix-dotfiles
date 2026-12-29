let
  colors = {
    fg = "#ebdbb2";
    red = "#fb4934";
    green = "#b8bb26";
    yellow = "#fabd2f";
    blue = "#83a598";
    aqua = "#8ec07c";
    orange = "#fe8019";
    gray = "#928374";
  };

  colored = color: text: ''<span color="${color}">${text}</span>'';
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings = {
      mainBar = {
        position = "top";
        layer = "top";

        modules-left = [
          "hyprland/workspaces"
        ];

        modules-center = [
          "mpris"
        ];

        modules-right = [
          "bluetooth"
          "network"
          "pulseaudio"
          "backlight"
          "power-profiles-daemon"
          "battery"
          "clock"
          "group/tray-drawer"
          "group/power-menu"
        ];

        "hyprland/workspaces" = {
          format = "{icon}";
          format-icons = {
            default = "";
            empty = "";
          };

          persistent-workspaces = {
            "*" = 10;
          };
        };

        mpris = {
          player = "spotify";
          format = "${colored colors.blue "󰝚"} {title} - {artist}";
          max-length = 50;
          format-stopped = "";
          tooltip-format = "{title} - {artist} - {album}";
        };

        bluetooth = {
          format = colored colors.blue "󰂯";
          format-connected = colored colors.blue "󰂱";
          format-disabled = colored colors.gray "󰂲";
          tooltip-format = "{controller_alias}\t{controller_address}";
          tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
          on-click = "bluetooth-menu";
        };

        network = {
          interval = 1;
          format-wifi = "{icon}";
          format-disconnected = "󰤮";
          format-icons = [
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];
          tooltip-format = "{ifname}: {ipaddr}/{cidr}\nSignal: {signalStrength}%";
          on-click = "nm-connection-editor";
        };

        pulseaudio = {
          format = "${colored colors.green "{icon}"} {volume}%";
          format-muted = "${colored colors.green "󰸈"} {volume}%";
          format-icons = {
            default = [
              "󰕿"
              "󰖀"
              "󰖀"
              "󰖀"
              "󰖀"
              "󰖀"
              "󰕾"
              "󰕾"
              "󰕾"
              "󰕾"
            ];
          };

          on-click = "pamixer -t";
          on-click-right = "pavucontrol";
          scroll-step = 1;
        };

        backlight = {
          format = "${colored colors.yellow "{icon}"} {percent}%";
          format-icons = [
            "󰛩"
            "󱩎"
            "󱩏"
            "󱩐"
            "󱩑"
            "󱩒"
            "󱩓"
            "󱩔"
            "󱩕"
            "󱩖"
            "󰛨"
          ];

          on-scroll-up = "brightnessctl set 1%+";
          on-scroll-down = "brightnessctl set 1%-";
          on-click = "hyprctl hyprsunset identity";

          tooltip = false;
        };

        power-profiles-daemon = {
          format = "{icon}";
          format-icons = {
            performance = colored colors.red "󰓅";
            balanced = colored colors.orange "󰾅";
            power-saver = colored colors.aqua "󰾆";
          };
          tooltip-format = "Power profile: {profile}";
        };

        battery = {
          states = {
            warning = 20;
            critical = 10;
          };
          interval = 1;
          format = "${colored colors.aqua "{icon}"} {capacity}%";
          format-charging = "${colored colors.aqua "{icon}"} {capacity}%";
          format-warning = "${colored colors.yellow "{icon}"} {capacity}%";
          format-critical = "${colored colors.red "{icon}"} {capacity}%";
          format-icons = [
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
        };

        clock = {
          interval = 1;
          format = "${colored colors.orange "󱑍"} {:%H:%M}";
          format-alt = "${colored colors.orange "󱑍"} {:%m-%d-%Y %H:%M:%S}";
          tooltip-format = "<tt><small>{calendar}</small></tt>";
          calendar = {
            mode = "month";
            mode-mon-col = 3;
            weeks-pos = "right";
            on-scroll = 1;
            format = {
              days = colored colors.fg "<b>{}</b>";
              weeks = colored colors.aqua "<b>W{}</b>";
              months = colored colors.yellow "<b>{}</b>";
              today = colored colors.red "<b><u>{}</u></b>";
              weekdays = colored colors.green "<b>{}</b>";
            };
          };
        };

        "group/tray-drawer" = {
          orientation = "horizontal";
          drawer = {
            transition-left-to-right = false;
            transition-duration = 500;
            children-class = "tray-child";
          };
          modules = [
            "custom/tray-icon"
            "tray"
          ];
        };

        "custom/tray-icon" = {
          format = "󰀻";
          tooltip = false;
        };

        "tray" = {
          icon-size = 14;
          spacing = 10;
        };

        "group/power-menu" = {
          "orientation" = "horizontal";

          "drawer" = {
            "transition-left-to-right" = false;
            "transition-duration" = 500;
            "children-class" = "power-menu-child";
          };

          "modules" = [
            "custom/power"
            "custom/lock"
            "custom/reboot"
          ];
        };

        "custom/power" = {
          "format" = "";
          "on-click" = "shutdown now";
          "tooltip" = false;
        };

        "custom/lock" = {
          "format" = "󰍁";
          "on-click" = "hyprlock";
          "tooltip" = false;
        };

        "custom/reboot" = {
          "format" = "󰜉";
          "on-click" = "reboot";
          "tooltip" = false;
        };
      };
    };

    style = ./waybar.css;
  };
}
