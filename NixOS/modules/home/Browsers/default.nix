{ pkgs, ... }:

{
  imports = [
    # ./Floorp
    # ./helium.nix
    # ./Waterfox
    ./Zen
  ];

  home.packages = with pkgs; [
    # inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    chromium
  ];
}
