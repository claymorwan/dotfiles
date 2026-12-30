let
  inherit (import ./vars.nix)
  window_gap
  ;

  background-effect = {
    blur = true;
    xray = false;
  };
in
{
  programs.niri.settings = {
    workspaces = {
      "chat" = {
        open-on-output = "DP-3";
      };
    };
    
    window-rules = [
      {
        inherit background-effect;
        clip-to-geometry = true;
        draw-border-with-background = false;
        open-maximized-to-edges = false;
        opacity = 0.95;
        on-xdg-activate = "focus";
        
        popups = {
          inherit background-effect;
        };

        geometry-corner-radius = let
          radius = 20.0;
        in {
          bottom-left = radius;
          bottom-right = radius;
          top-left = radius;
          top-right = radius;
        };
      }

      # Float
      {
        matches = [ 
          { 
            app-id = "guifetch|yad|zenity|wev|org\.gnome\.FileRoller|file-roller|blueman-manager|com\.github\.GradienceTeam\.Gradience"
              + "|feh|imv|system-config-printer|org.freedesktop.impl.portal.desktop.kde|xdg-desktop-portal-gtk|nz.co.mega.megasync|delta-patcher"
              + "|.*Windows.*|be.alexandervanhee.gradia|qalculate-gtk|org.quickshell|.*scrcpy.*|org.kde.kdeconnect.daemon|XEyes|com-group_finity-mascot-MainKt";
          }
          {
            app-id = "com-abdownloadmanager-desktop-AppKt";
            title = "Add Download, float on";
          }
          {
            app-id = "lutris";
            title = "^Log for.*";
          }
          {
            app-id = "omikuji";
            title = "^omikuji · .* logs$";
          }
      
          # Dialogs
          {
            title = "(Select|Open)( a)? (File|Folder)(s)?|(Operation|Upload)( Progress)?|.* Properties|Export Image as PNG"
            + "|GIMP Crash Debug|Save As|Library";
          }

        ];
        open-floating = true;
      }

      # Steam
      {
        matches = [{ app-id = "steam"; }];
        excludes = [{ title = "Steam"; }];
        open-floating = true;
      }

      # Limo
      {
        matches = [{ app-id = "limo"; }];
        excludes = [{ title = "Limo"; }];
        open-floating = true;
      }

      {
        matches = [{
          app-id = "steam";
          title = "^notificationtoasts_([0-9]+|undefined)_desktop$" ;
        }];
        open-floating = true;
        open-focused = false;
        default-floating-position = {
          x = 5;
          y = 5;
          relative-to = "bottom-right";
        };
      }

      {
        matches = [{ app-id = "com.danklinux.dms"; }];
        excludes = [{ title = "Settings"; }];

        open-floating = true;
      }

      # Looping
      {
        matches = [{ app-id = "looping.exe"; }];
        excludes = [
          { title = "^Looping - [.*]"; }
          { title = ""; }
        ];

        open-floating = true;
      }

      # Float and resize
      {
        matches = [{ app-id = "org\.gnome\.Settings"; }];
        open-floating = true;
        default-column-width = { proportion = 0.7; };
        default-window-height = { proportion = 0.8; };
      }
      {
        matches = [{ app-id = "org\.pulseaudio\.pavucontrol|yad-icon-browser"; }];
        open-floating = true;
        default-column-width = { proportion = 0.6; };
        default-window-height = { proportion = 0.7; };
      }
      {
        matches = [{ app-id = "^nwg.*"; }];
        open-floating = true;
        default-column-width = { proportion = 0.5; };
        default-window-height = { proportion = 0.6; };
      }
      {
        matches = [{ title = "terminal-(filechooser|filepicker)"; }];
        open-floating = true;
        default-column-width = { proportion = 0.65; };
        default-window-height = { proportion = 0.61; };
      }

      # Picture in picture
      {
        matches = [{ title = "Picture(-| )in(-| )[Pp]icture"; }];
        open-floating = true;
        default-floating-position = {
          x = window_gap;
          y = window_gap;
          relative-to = "bottom-right";
        };
      }
      {
        matches = [{
          app-id = ".*discord.*|equibop|vesktop";
          title = "Discord Popout";
        }];
        open-floating = true;
        default-column-width = { proportion = 0.27; };
        default-window-height = { proportion = 0.27; };
        default-floating-position = {
          x = window_gap;
          y = window_gap;
          relative-to = "bottom-right";
        };
      }

      {
        matches = [
          { app-id = ".*discord.*|equibop|vesktop|whatsapp|BeeperTexts|fluxer_(app|desktop)|stoat-desktop"; }
          {
            app-id = "electron";
            title = ".*Discord.*";
          }
        ];
        open-on-workspace = "chat";
        open-focused = true;
        open-maximized = true;
      }

      {
        matches =[{ app-id = "^controlos$"; }];
        open-maximized-to-edges = true;
        opacity = 1.0;
        background-effect = {
	      	blur = false;
	      };
      }

      # Game specific rules;
      {
        matches = [{
          app-id = "steam_app_default";
          title = "^BepInEx .*$";
        }];
        open-floating = true;
      }
      {
        matches = [{ app-id = ".gamescope-wrapped"; }];
        open-maximized = true;
      }
      {
        matches = [
          {
            app-id = "steam_app_default";
            title = "VS Impostor: V4";
          }
        ];
        open-fullscreen = true;
      }
    ];

    layer-rules = [
      {
        matches = [{ namespace = "^dms:"; }];
        background-effect.xray = false;
      }
      {
        matches = [{ namespace = "^dms-clipboardPlus-panel"; }];
        inherit background-effect;
      }
      # {
      #   matches = [{ namespace = "^dms:(notification-.*)"; }];
      #   block-out-from = "screen-capture";
      # }
      # {
      #   matches = [{ namespace = "dms:(modal|spotlight|polkit|keybinds|notification-center-modal|workspace-overview|color-picker|clipboard|process-list-modal)"; }];
      #   baba-is-float = true;
      # }
      {
        matches = [{ namespace = "dms:blurwallpaper"; }];
        place-within-backdrop = true;
      }
    ];
  };
}
