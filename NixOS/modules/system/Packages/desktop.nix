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
      package = pkgs.niri-unstable;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    pvpn = {
      enable = true;
      users = [ username ];
    };

    vlc = {
      enable = true;
      plugins = with pkgs; [
        vlc-bittorrent
      ];
    };

    appimage.enable = true;
    kdeconnect.enable = true;
    veshell.enable = true;
    gpu-screen-recorder.enable = true;
    # droidcam.enable = true;
  };
  
  environment.systemPackages = with pkgs; [
    pinentry-gnome3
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

    (python3.withPackages (p: with p; [
    ]))
    lua
  ]
  ++ gstPackages
  ; 
}
