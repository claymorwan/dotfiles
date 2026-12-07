{ inputs, pkgs, config, username, ... }:

let
  gstPackages = with pkgs.gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-libav
    # gst-vaapi
  ];
in 
{
  imports = [
    # inputs.nurpkgs.nixosModules.pvpn
    inputs.nur.repos.claymorwan.nixosModules.pvpn
    inputs.veshell.nixosModules.default
    # inputs.niri.nixosModules.niri
    ./flatpak.nix
  ];

  nixpkgs.config.allowBroken = true;
  systemd.user.services.niri-flake-polkit.enable = false;

  programs = {
    hyprland = {
      enable = false;
      package = pkgs.hyprland;
      withUWSM = false;
    };

    hyprlock.enable = config.programs.hyprland.enable;

    niri = {
      enable = true;
      # package = pkgs.niri-unstable;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    appimage = {
      enable = true;
      # binfmt = true;
    };

    kdeconnect = {
      enable = true;
      # package = pkgs.valent;
    };

    pvpn = {
      enable = true;
      users = [ username ];
    };

    veshell.enable = true;
    gpu-screen-recorder.enable = true;
    # droidcam.enable = true;
  };
  
  environment.systemPackages = with pkgs; [
    gnome-firmware
    droidcam
    ffmpeg-full
    uwsm
    v4l-utils
    wl-clipboard
    rar
    unzip
    efibootmgr
    imagemagick
    usbutils
    wlr-randr
    android-tools
    mesa-demos
    libva-utils
    gdb
    nuget-to-json
    usbutils
    wlr-randr
    android-tools
    mesa-demos
    libva-utils
    gdb
    nuget-to-json

    gnumake
    gcc
    python3
    uv
    lua
    go
    dotnetCorePackages.dotnet_10.sdk

    vlc
    mpv
  ]
  ++ gstPackages
  ; 
}
