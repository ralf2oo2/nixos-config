{inputs, pkgs, ...}: {
  imports = [
    inputs.mango.hmModules.mango
    inputs.noctalia.homeModules.default
  ];
  wayland.windowManager.mango = {
    enable = true;

    settings = {
    # Window effects
      blur = 1;
      blur_optimized = 1;
      blur_params = {
        radius = 5;
        num_passes = 2;
      };
      border_radius = 6;
      focused_opacity = 1.0;

      sloppy_focus = 0;
      focus_cross_monitor = 1;

      # Animations - use underscores for multi-part keys
      animations = 1;
      animation_type_open = "slide";
      animation_type_close = "slide";
      animation_duration_open = 400;
      animation_duration_close = 800;

      # Or use nested attrs (will be flattened with underscores)
      animation_curve = {
        open = "0.46,1.0,0.29,1";
        close = "0.08,0.92,0,1";
      };

      # Use lists for duplicate keys like bind and tag_rule
      bind = [
        "SUPER,P,reload_config"
        "SUPER,C,killclient"
        "SUPER,R,spawn,wofi --show drun"
        "SUPER,Q,spawn,alacritty"
        "CTRL,PRINT,spawn,flameshot gui"

        "SUPER,h,focusdir,left"
        "SUPER,j,focusdir,down"
        "SUPER,k,focusdir,up"
        "SUPER,l,focusdir,right"

        "SUPER+ALT,h,exchange_client,left"
        "SUPER+ALT,j,exchange_client,down"
        "SUPER+ALT,k,exchange_client,up"
        "SUPER+ALT,l,exchange_client,right"

        "SUPER+SHIFT,j,tagmon,down"
        "SUPER+SHIFT,h,tagmon,left"
        "SUPER+SHIFT,k,tagmon,up"
        "SUPER+SHIFT,l,tagmon,right"

        "SUPER,M,setlayout,tile"
        "SUPER,N,setlayout,monocle"

        "SUPER,Space,togglefloating"

        "ALT,R,setkeymode,resize"
      ];

      tag_rule = [
        "id:1,layout_name:tile"
        "id:2,layout_name:scroller"
      ];

      exec_once = [
        "noctalia"
      ];

      monitor_rule = [
        "name:^DP-4$,width:1920,height:1080,refresh:144,x:1440,y:0,scale:1"
        "name:^HDMI-A-6$,width:1440,height:900,refresh:60,x:0,y:0,scale:1,primary:1"
      ];

      # Keymodes (submaps) for modal keybindings
      key_mode = {
        resize = {
          bind = [
            "NONE,h,resizewin,-20,0"
            "NONE,l,resizewin,20,0"
            "NONE,k,resizewin,0,-20"
            "NONE,j,resizewin,0,20"
            "NONE,Escape,setkeymode,default"
            "CTRL, bracketleft, setkeymode, default"
          ];
        };
      };
    };
  };

  programs.noctalia = {
      enable = true;

      settings = { # This may also be a string or path to a .toml file.
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };
        
        shell = {
          launch_apps_as_systemd_services = true;
        };

        # wallpaper = {
        #   enabled = true;
        #   default.path = "/path/to/wallpapers/wallpaper.png";
        # };
      };
    };

  home.packages = with pkgs; [
    alacritty
    wofi
    swaynotificationcenter
  ];
}