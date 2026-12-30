{ inputs, pkgs, config, self,... }:

let
  # Using `self` to point to a patch makes the package rebuild every time so gotta use this instead
  patchDir = ../../../pkgs/Patches;

  mkLocalPkg = path: pkgs.callPackage "${self}/pkgs/${path}" { };
in 
{
  nixpkgs.overlays = [
    inputs.niri.overlays.niri

    (final: prev: {
      local-utils = pkgs.callPackage "${self}/pkgs/utils.nix" { };

      # Overrides
      gradia = prev.gradia.overrideAttrs (finalAttrs: {
        patches = [ "${patchDir}/0001-style-stdin-remove-extra-text-from-stdin.patch" ];
      });

      yazi = prev.yazi.override {_7zz = pkgs._7zz-rar; };

      # Local packages
      shijima-qt-bin = mkLocalPkg "shijima-qt-bin";
      wallpaperengine-gui = mkLocalPkg "wallpaperengine-gui";
      git-fish = mkLocalPkg "git-fish";

      mouse-cursor = (mkLocalPkg "cursors").override { cursorName = config.globVars.mouseCursor.name; };

      catppuccin-kde = mkLocalPkg "catppuccin-kde";

      ## Fonts
      no-continue = mkLocalPkg "Fonts/no-continue.nix";
      zzz-font = mkLocalPkg "Fonts/zzz";

      ## Millennium
      millennium-material-theme = pkgs.callPackage "${self}/pkgs/Millennium/themes/millennium-material-theme" { inherit (inputs) millennium-material-theme-src; };
      extendium = mkLocalPkg "Millennium/plugins/extendium";
    })
  ];
}
