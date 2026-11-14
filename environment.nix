{ pkgs, ... }:
{
  environment = {
    systemPackages = with pkgs; [
      # GTK
      gtk3
      glib
      gobject-introspection

      # Teclado
      libxkbcommon

      # X11
      libxcb
      xorg.libX11
      xorg.libXext
      xorg.libXrender
      xorg.libXi
      xorg.libXfixes
      xorg.libXrandr
      xorg.libXcursor

      # Fontes
      freetype
      fontconfig

      # Gráficos
      libGL
      mesa

      # Áudio
      alsa-lib
      libpulseaudio

      # Dependências gerais
      stdenv.cc.cc.lib
      zlib
      openssl
      dbus
      cairo
      pango
      gdk-pixbuf
      git
      curl
      btop
      fastfetch
      hyfetch
      helix
      vscode
      vivaldi
      rustc
      cargo
      git
      cmake
      pkg-config

      dbus
      glib
      atk
      gtk3
      wayland
      libxkbcommon
      libGL
      mesa
      dbus
      dbus.dev
      niri
      kitty
      zsh
      noctalia
      xwayland
      xwayland-satellite
      vesktop
      nautilus
      gcc
      xorg.libxcb
      xorg.libX11
      xorg.libXcursor
      xorg.libXi
      xorg.libXrandr
      libxkbcommon
      gnumake
      ydotool
      nixfmt
    ];
    variables.NIX_LD_LIBRARY_PATH = "/run/current-system/sw/share/nix-ld/lib";
  };
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
  ];
}
