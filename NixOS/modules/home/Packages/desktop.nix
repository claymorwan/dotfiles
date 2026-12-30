{ inputs, pkgs, config, host, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  ctp-libreoffice = pkgs.fetchFromGitHub {
    owner = "catppuccin";
    repo = "libreoffice";
    rev = "ffcbb74525eb2837b214cd5a3f2570eb7b1f3dc0";
    hash = "sha256-NAQJPIbJVUZFkFfdyywv1A38N06gwdLd5Uge6eqPPJM=";
  };
in
{
  imports = [
    # inputs.nurpkgs.homeModules.shimelinux
    inputs.nur.repos.claymorwan.homeModules.shimelinux
    ./flatpak.nix
  ];
  
  programs = {
    nix-init = {
      enable = true;
      settings = {
        maintainers = [ "claymorwan" ];
      };
    };

    shimelinux = {
      enable = true;
      autostart = host == "nixos";
    };

    libreoffice = {
      enable = true;
      settings = {
        
      };
    };

    # onlyoffice.enable = true;
    btop.enable = true;
  };

  home.packages = with pkgs; [
    # CLIs
    speedtest-cli
    dragon-drop
    scrcpy
    yt-dlp
    zenity
    linux-wallpaperengine
    inputs.wl_shimeji.packages.${system}.default
    wineWow64Packages.full
    xdelta
    inputs.lncur.packages.${system}.default

    # GUI
    # veracrypt
    localsend
    gnome-font-viewer
    gnome-disk-utility
    bottles
    obsidian
    qalculate-gtk
    # intiface-central
    polychromatic
    # audacity
    # winboat
    # gradia
    shiru
    nicotine-plus
    gpu-screen-recorder-ui
    gpu-screen-recorder-gtk
    handbrake
    inputs.kopuz.packages.${system}.default
    pwvucontrol
    loupe

    # Kde stuff
    # kdePackages.gwenview
    kdePackages.ksshaskpass
  ];

  xdg.configFile = let
    libreoffice-ctp-name = "catppuccin-${config.catppuccin.flavor}-${config.catppuccin.accent}.soc";
  in
  {
    "libreoffice/4/user/config/${libreoffice-ctp-name}"= {
      inherit (config.programs.libreoffice) enable;
      source = "${ctp-libreoffice}/themes/${config.catppuccin.flavor}/${config.catppuccin.accent}/${libreoffice-ctp-name}";
    };
  };
}
