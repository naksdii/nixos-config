{
  config,
  pkgs,
  lib,
  inputs,
  self,
  ...
}:
let
  spicetify = inputs.spicetify-nix;
in
{
  imports = [
    spicetify.homeManagerModules.default
  ];

  home = {
    username = "naksdii";
    homeDirectory = "/home/naksdii";
    stateVersion = "26.05";
    packages = with pkgs; [
      cowsay
      easyeffects
      mpv
      rofi
      helix
      tmux
      kdePackages.dolphin
      jdk21
      cargo
      grim
      slurp
      obsidian
      pineconemc
      clang-tools
      rust-analyzer
      typescript-language-server
      nodejs
      pyright
      bash-language-server
      nixd
      nixfmt
      clang
      rustfmt
      black
      shfmt
      clang-tools
      prettier
    ];
  };
  programs = {
    home-manager.enable = true;

    helix = {
      enable = true;

      settings = {
        theme = "earl_grey";

        editor = {
          line-number = "relative";
          mouse = true;
          auto-save = true;
          bufferline = "multiple";
          true-color = true;

          cursor-shape = {
            normal = "block";
            insert = "bar";
            select = "underline";
          };

          indent-guides = {
            render = true;
            character = "│";
          };

          lsp = {
            display-messages = true;
            display-inlay-hints = true;
            auto-signature-help = true;
            display-signature-help-docs = true;
          };

          completion-trigger-len = 1;
          auto-completion = true;
          auto-info = true;
          completion-timeout = 250;
          preview-completion-insert = true;

          inline-diagnostics = {
            cursor-line = "warning";
            other-lines = "error";
          };
        };
      };

      themes = {
        autumn_night_transparent = {
          inherits = "autumn_night";
          "ui.background" = { };
        };
      };

      languages = {
        language-server = {
          clangd = {
            command = "${lib.getExe' pkgs.clang-tools "clangd"}";
            args = [ "--background-index" ];
          };

          rust-analyzer = {
            command = "${lib.getExe pkgs.rust-analyzer}";
            config = {
              check.command = "clippy";
              cargo.allFeatures = true;
              procMacro.enable = true;
            };
          };

          typescript-language-server = {
            command = "${lib.getExe pkgs.typescript-language-server}";
            args = [ "--stdio" ];
          };

          pyright = {
            command = "${lib.getExe' pkgs.pyright "pyright-langserver"}";
            args = [ "--stdio" ];
          };

          bash-language-server = {
            command = "${lib.getExe pkgs.bash-language-server}";
            args = [ "start" ];
          };

          nixd = {
            command = "${lib.getExe pkgs.nixd}";
            args = [ "--semantic-tokens=true" ];

            config.nixd =
              let
                nixosConfiguration = "mynixos";
                flakeRef = "(builtins.getFlake (toString /etc/nixos/.))";
                nixosOpts = "${flakeRef}.nixosConfigurations.${nixosConfiguration}.options";
              in
              {
                nixpkgs.expr = "${flakeRef}.inputs.nixpkgs";

                options = {
                  nixos.expr = nixosOpts;
                  home-manager.expr = "${nixosOpts}.home-manager.users.type.getSubOptions []";
                };
              };
          };
        };

        language = [
          {
            name = "c";
            language-servers = [ "clangd" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.clang}";
          }

          {
            name = "cpp";
            language-servers = [ "clangd" ];
            auto-format = true;
            formatter.command = "${lib.getExe' pkgs.clang-tools "clang-format"}";
          }

          {
            name = "javascript";
            language-servers = [ "typescript-language-server" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.prettier}";
            formatter.args = [
              "--parser"
              "babel"
            ];
          }

          {
            name = "typescript";
            language-servers = [ "typescript-language-server" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.prettier}";
            formatter.args = [
              "--parser"
              "typescript"
            ];
          }

          {
            name = "tsx";
            language-servers = [ "typescript-language-server" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.prettier}";
            formatter.args = [
              "--parser"
              "typescript"
            ];
          }

          {
            name = "jsx";
            language-servers = [ "typescript-language-server" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.prettier}";
            formatter.args = [
              "--parser"
              "babel"
            ];
          }
          {
            name = "rust";
            language-servers = [ "rust-analyzer" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.rustfmt}";
          }

          {
            name = "python";
            language-servers = [ "pyright" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.black}";
            formatter.args = [ "-" ];
          }

          {
            name = "bash";
            language-servers = [ "bash-language-server" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.shfmt}";
            formatter.args = [
              "-i"
              "4"
            ];
          }

          {
            name = "nix";
            language-servers = [ "nixd" ];
            auto-format = true;
            formatter.command = "${lib.getExe pkgs.nixfmt}";
          }
        ];
      };
    };

    spicetify =
      let
        spicePkgs = spicetify.legacyPackages.${pkgs.stdenv.hostPlatform.system};
      in
      {
        enable = true;

        enabledExtensions = with spicePkgs.extensions; [
          adblock
          hidePodcasts
        ];
        enabledCustomApps = with spicePkgs.apps; [
          newReleases
        ];
        enabledSnippets = with spicePkgs.snippets; [
          rotatingCoverart
          pointer
        ];
      };
  };
}
