{ osConfig, ... }:

{
  programs.zed-editor = {
    enable = true;

    extensions = [
      "nix"
      "lua"
      "catppuccin-icons"
    ];

    mutableUserSettings = false;
    userSettings = {
      cli_default_open_behavior = "existing_window";
      helix_mode = true;
      vim.use_system_clipboard = "never";
      project_panel = {
        dock = "left";
      };
      
      outline_panel = {
        dock = "left";
      };
      
      collaboration_panel = {
        dock = "left";
      };
      
      agent = {
        button = false;
        dock = "right";
      };
      
      git_panel = {
        dock = "left";
      };

      buffer_font_family = osConfig.globVars.font_family;
      icon_theme = "Catppuccin Mocha";
    };
  };
}
