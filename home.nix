{
  config,
  pkgs,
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
      pineconemc
    ];
  };
  programs = {
    home-manager.enable = true;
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
