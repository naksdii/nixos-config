{ config, pkgs, ... }:
{

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];

    config = {
      niri = {
        default = [
          "gnome"
          "gtk"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gnome" ];
      };
    };
  };

  users = {
    users = {
      naksdii = {
        shell = pkgs.zsh;
        isNormalUser = true;
        description = "Micaelle";
        extraGroups = [
          "networkmanager"
          "wheel"
          "ydotool"
        ];
      };
    };
  };

  programs = {
    xwayland.enable = true;
    nix-ld.enable = true;
    niri.enable = true;
    gamescope.enable = true;
    ydotool.enable = true;
    zsh = {
      enable = true;
      enableSyntaxHighlighting = true;
      autosuggestions.enable = true;
      ohMyZsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [ "git" ];
      };
    };
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
    obs-studio = {
      enable = true;
      enableVirtualCamera = true;
      plugins = with pkgs.obs-studio-plugins; [
        droidcam-obs
      ];
    };
  };

  services = {
    snap.enable = true;
    ratbagd.enable = true;
    flatpak.enable = true;
    pulseaudio.enable = false;

    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };

    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd 'niri-session'";
          user = "naksdii";
        };
      };
    };
    xserver.xkb = {
      layout = "br";
      variant = "";
    };
  };

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
