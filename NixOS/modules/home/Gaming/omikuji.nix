{ inputs, pkgs, osConfig, ... }:

{
  imports = [
    inputs.omikuji.homeModules.default
  ];

  programs.omikuji = {
    enable = true;
    package = inputs.omikuji.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      extraLibraries = (_prev: ( with pkgs; [
        nspr
        libxdamage
        libvlc
        icu
      ]));

      buildFHSEnv = args: pkgs.buildFHSEnv (args // {
        profile = ''export QT_STYLE_OVERRIDE=Fusion'';
      });
    };
    
    defaultWinePackage = inputs.proton-cachyos.packages.${pkgs.stdenv.hostPlatform.system}.default;

    winePackages = [ pkgs.wineWow64Packages.full ];
    protonPackages = osConfig.programs.steam.extraCompatPackages;

    extraPackages = with pkgs; [
      umu-launcher
    ];

    settings = {

      defaults = {
        wine = {
          ntsync = true;
          dxvk = true;
          vkd3d = true;
          d3d_extras = true;
          fsr = true;
          battleye = true;
          easyanticheat = true;
          graphics_driver = "wayland";
        };

        # launch.env.PROTON_USE_WAYLAND = "1";

        graphics.mangohud = true;
        graphics.gamescope.enabled = false;
        system.gamemode = true;
      };

      apps = {
        theme = {
          follow_system_colors = false;
          colors = {
            bg = "#181825";
            surface = "#1e1e2e";
            accent = "#cba6f7";
            accentText = "#11111b";
            text = "#cdd6f4";
            error = "#f38ba8";
            success = "#a6e3a1";
            warning = "#f9e2af";
          };
        };

        # categories = [
        #   {
        #     enabled = true;
        #     name = "FNAF";
        #     icon = "star";
        #     kind = "tag";
        #     value = "fnaf";
        #   }
        #
        #   {
        #     enabled = true;
        #     name = "NSFW";
        #     icon = "shield_moon";
        #     kind = "tag";
        #     value = "nsfw";
        #   }
        #
        #   {
        #     enabled = true;
        #     name = "Tools";
        #     icon = "build";
        #     kind = "tag";
        #     value = "tools";
        #   }
        #
        #   {
        #     enabled = true;
        #     name = "Itch.io";
        #     icon = "bookmark_check";
        #     kind = "tag";
        #     value = "itch.io";
        #   }
        # ];
      };
    };
  };
}
