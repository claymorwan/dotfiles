{ pkgs, config, ... }:

{
  imports = [
    ./overlays.nix
  ];

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      extra-substituters = [
        "https://nix-community.cachix.org"
        "https://kopuz.cachix.org"
        "https://omikuji.cachix.org"
        "https://nurpkgs-claymorwan.cachix.org"
        "https://nix-cache.duxlabs.dev"
        "https://veshell.cachix.org"
        "https://niri-epireyn.cachix.org"
      ];
      
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "kopuz.cachix.org-1:J2X3AnAYhKTJW5S3aCLoA1ckonQXVNZMQvhZA0YAufw="
        "omikuji.cachix.org-1:dS6sbpMxarHWIIk3y0R7KXz3eVHUg1lo/y3gMbv4JhM="
        "nurpkgs-claymorwan.cachix.org-1:kgQdj1q9CuJvKpz0nI1OttuqmfAQE6YmWD25PMLIwp0="
        "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
        "veshell.cachix.org-1:C8J71PCJ1Fx4+4shICPNsSOnGgijVEHZCTrWhbYyjOI"
        "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
      ];

      auto-optimise-store = true;
      trusted-users = [ "@wheel" ];
    };

    gc = {
      automatic = false;
      dates = "weekly";
      options = "--delete-older-than 1w";
    };
  };

  # Allow unfree pkg
  nixpkgs.config= {
    allowUnfree = true;
    allowBroken = true;
    permittedInsecurePackages = [
      "electron-38.8.4"
      "electron-39.8.10"
      "nodejs-20.20.2"
      "electron-40.10.5"
      "electron-42.11.18"
    ];
  };

  programs = {
    nh = {
      enable = true;
      flake = config.globVars.flake_dir;
      clean = {
        enable = true;
        extraArgs = "--keep-since 4d --keep 3";
      };
    };
    
    nix-ld = {
      # enable = true;

      libraries = [
        (pkgs.runCommand "steamrun-lib" { } "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
      ]
      ++ (with pkgs; [
        # lib here
      ]);
    };
  };

  # Nix related packages
  environment.systemPackages = with pkgs; [
    nurl
    update-nix-fetchgit
    nixpkgs-review
    rom
    expect
    nix-update
  ];
}
