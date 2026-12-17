{ inputs, pkgs, host, lib, config, osConfig, ... }:

let
  dms-plugins = config.programs.dank-material-shell.plugins;
  system = pkgs.stdenv.hostPlatform.system;
  plugin-packages = inputs.dms-plugin-registry.packages.${system};
  inherit (lib) mkIf optionals;
in 
{

  imports = [
    inputs.dms-plugin-registry.homeModules.default
    inputs.nix-monitor.homeManagerModules.default
  ];

  # Deps for plugins
  # Lots of them are already installed but it don't to add them here too
  home.packages = with pkgs; [
    (mkIf dms-plugins.amdGpuMonitor.enable amdgpu_top)
    (mkIf dms-plugins.displayManager.enable ddcutil)
    (mkIf dms-plugins.discordVoice.enable python3)
    (mkIf dms-plugins.timer.enable libnotify)
    (mkIf dms-plugins.dankBitwarden.enable rbw)
  ]
  ++ optionals dms-plugins.usbManager.enable (with pkgs; [
      udisks
      bash
      util-linux
      parted
      dosfstools
      e2fsprogs
      exfatprogs
      polkit
    ])
  ++ optionals dms-plugins.liveChartSchedule.enable (with pkgs; [
      python3
      qt6.qt5compat
    ])
  ++ optionals dms-plugins.mpvpaperWallpaper.enable (with pkgs; [
      mpvpaper
      ffmpeg-headless
    ])
    ++ optionals dms-plugins.screenCaptureToolbar.enable (with pkgs; [
      slurp
      grim
      jq
    ])
    ++ optionals dms-plugins.materialPlayer.enable (with pkgs; [
      python3
      cava
    ])
    ++ optionals dms-plugins.shelf.enable (with pkgs; [
      _7zz
      python3
      udisks
      xdg-utils
    ])
  ;

  programs = {
    nix-monitor = {
      enable = true;

      # rebuildCommand = [
      #   "sh"
      #   "-c"
      #   "sudo ${pkgs.nh}/bin/nh os switch ${osConfig.globVars.flake_dir} --hostname ${host} --no-nom --bypass-root-check"
      # ];

      generationsCommand = [
        (lib.getExe pkgs.nushell)
        "-c"
        "nh os info | lines | drop nth 0 1 | length"
      ];

      storeSizeCommand = [
        "sh"
        "-c"
        "nix path-info --json --all | ${lib.getExe pkgs.jq} 'map(.narSize) | add' | numfmt --to=iec"
      ];

      updateInterval = 600;

      # gcCommand = [
      #   "sh"
      #   "-c"
      #   "sudo ${pkgs.nh}/bin/nh clean all ${osConfig.programs.nh.clean.extraArgs}"
      # ];
    };

    dank-material-shell = {
      plugins = {
        shelf.enable = true;
        dankBitwarden.enable = true;
        dankKDEConnect.enable = true;
        quickCapture.enable = true;
        # linuxWallpaperEngine.enable = true;
        webSearch.enable = true;
        calculator.enable = true;
        emojiLauncher.enable = true;
        dockerManager.enable = true;
        dankPomodoroTimer.enable = true;
        dankDesktopWeather.enable = true;
        mediaFrame.enable = true;
        dankHyprlandWindows.enable = osConfig.programs.hyprland.enable;
        developerUtilities.enable = true;
        dankAudioVisualizer.enable = true;
        usbManager.enable = true;
        easyEffects.enable = config.services.easyeffects.enable;
        discordVoice.enable = true;
        desktopWidgetToggle.enable = true;
        dropdownMenu.enable = true;
        screenCaptureToolbar.enable = true;
        materialPlayer.enable = true;
        batteryOSD.enable = lib.mkIf (host == "nixos-laptop") true;

        # dms-common = {
        #   enable = true;
        #   src = inputs.dms-common;
        # };

        liveChartSchedule = { 
          # enable = true;
          src = let
            liveChartSchedule = plugin-packages.liveChartSchedule;
          in
          lib.mkForce (pkgs.symlinkJoin {
            inherit (liveChartSchedule) pname version;

            paths = [ liveChartSchedule ];
            nativeBuildInputs = with pkgs; [
              python3Packages.wrapPython
            ];

            pythonInputs = with pkgs.python3Packages; [
              beautifulsoup4
              browser-cookie3
            ];

            postBuild = ''
              buildPythonPath "$pythonInputs"

              wrapProgram $out/fetch_livechart.py \
                --prefix PATH : $program_PATH \
                --set PYTHONHOME ${pkgs.python3} \
                --set PYTHONPATH $program_PYTHONPATH
            '';
          });
        };
      };
    };
  };
}
