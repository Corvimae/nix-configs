{ inputs, config, lib, pkgs, ... }: 

let 
  enable = config.may.features.desktop.enable && config.may.desktopShell == "noctalia";
  wallpaper = ../../../assets/wallpapers/${config.may.desktop.wallpaper or "generic"}-wallpaper.png;
  wallpaperLocation = "${config.home.homeDirectory}/Pictures/Wallpapers/wallpaper.png";
in {
  config = lib.mkIf enable {
    home.file.${wallpaperLocation} = {
      source = wallpaper;
    };

    home.packages = with pkgs; [
      grim
      satty
      slurp
      wl-clipboard
      mission-center
      may.future-cyan-hyprcursor
    ];

    programs.noctalia = {
      enable = true;

      systemd.enable = true;

      settings = {
        theme = {
          mode = "light";
          source = "community";
          community_palette = "Lilac AMOLED";
          wallpaper_scheme = "muted";
          # builtin = "Catppuccin";
        };

        wallpaper = {
          enabled = true;
          default.path = wallpaperLocation;
        };

        dock = {
          enabled = true;
          icon_size = 32;
          launcher_position = "start";
          launcher_custom_image = "${pkgs.may.font-logos}/${config.may.desktop.launcherIcon}.svg";
          show_dots = true;
          show_instance_count = false;
          main_axis_padding = 10;
          cross_axis_padding = 4;
          item_spacing = 4;
          magnification = false;
          pinned = [
            "org.mozilla.Thunderbird"
            "firefox"
            "dev.noctalia.luciole"
            "vesktop"
            "slack"
            "codium"
            "steam"
            "com.mitchellh.ghostty"
          ];
        };

        control_center = {
          width = 900;
        };

        shell = {
          font_family = "Overpass";
          launch_apps_as_systemd_services = true;
          
          launcher = {
            categories = false;
            providers.session = {
              global = true;
            };
          };
          
          window_switcher = {
            mru = true;
          };

          polkit_agent = true;
        };

        bar.default = {
          end = [
            "tray"
            "privacy"
            "notifications"
            "clipboard"
            "bluetooth"
            "volume"
            "network"
            "brightness"
            "battery"
            "control-center"
            "settings"
            "session"
          ];

          start = [
            "workspaces"
            "cpu"
            "ram"
            "sysmon"
          ];

          thickness = 30;
          widget_spacing = 8;
        };

        widget = {
          brightness.enabled = false;
          clipboard.enabled = false;
          control-center.enabled = false;
          volume.show_label = false;
          network.show_label = false;
          clock.format = "%l:%M %P";
          cpu.visualization = "gauge";
          ram.visualization = "gauge";
          sysmon = {
            visualization = "gauge";
            stat = "disk_used_pct";
          };
        };

        idle.behavior.screen-off = {
          enabled = true;
          timeout = 900; # 15 minutes
          action = "screen_off";
        };

        theme.templates = {
          enable_builtin_templates = true;
          builtin_ids = [
            "luciole"
          ];
        };
      };
    };

    # requires password every time, not worth it.
    # home.activation = {
    #   syncGreeter = lib.hm.dag.entryAfter ["writeBoundary"] ''
    #     export PATH="${
    #       lib.makeBinPath ([  inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default ])
    #     }:$PATH"
    #     noctalia msg greeter-sync
    #   '';
    # };
  };
}