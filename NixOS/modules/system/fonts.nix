{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;
    enableGhostscriptFonts = true;
    fontDir.enable = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      corefonts
    ]
    ++ (with pkgs.nerd-fonts; [
      jetbrains-mono
      noto
    ]);
  };
}
