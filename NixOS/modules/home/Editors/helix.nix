{ inputs, pkgs, ... }:

{
  programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      # Nix
      inputs.nib.packages.${pkgs.stdenv.hostPlatform.system}.default
      # nil

      # Python
      ruff
      python313Packages.jedi-language-server

      # Qml
      kdePackages.qtdeclarative

      # Markdown
      marksman

      # Lua
      lua-language-server

      # JSON
      vscode-json-languageserver

      # Toml
      taplo

      # Yaml
      yaml-language-server

      # XML
      lemminx
    ];

    settings = {
      editor = {
        cursor-shape.insert = "bar";
        clipboard-provider = "wayland";
        file-picker = {
          hidden = false;
          deduplicate-links = false;
        };
      };

      keys.normal = {
        "C-s" = ":w";
        "C-q" = ":q";
      };
    };

    languages = {
      language = [
        {
          name = "rust";
          auto-format = false;
        }
        {
          name = "python";
          language-servers = [
            {
              name = "jedi";
              only-features = [ "completion" ];
            }
            "ruff"
          ];
        }
        {
          name = "nix";
          language-servers = [ "nib" ];
          auto-format = false;
        }
        {
          name = "xml";
          language-servers = [ "lemminx" ];
        }
      ];

      language-server = {
        nil.config.autoEvalInputs = true;
        lemminx.command = "lemminx";
        rust-analyzer.config.check.command = "clippy";
        nib = {
          command = "nib";
          args = [ "lsp" ];
        };
      };
    };
  };
}
