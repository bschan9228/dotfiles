# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # You can import other home-manager modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/home-manager):
    # inputs.self.homeManagerModules.example

    # Or modules exported from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModules.default

    # You can also split up your configuration and import pieces of it here:
    # ./nvim.nix
    inputs.self.homeManagerModules.cad
    inputs.self.homeManagerModules.editor
    inputs.self.homeManagerModules.git
    inputs.self.homeManagerModules.graphicseditor
    inputs.self.homeManagerModules.home
    inputs.self.homeManagerModules.terminal
    inputs.self.homeManagerModules.webbrowser
    #inputs.self.homeManagerModules.niri
    inputs.self.homeManagerModules.hyprland
  ];

  nixpkgs = {
    # You can add overlays here
    overlays = [
      # Add overlays your own flake exports (from overlays and pkgs dir):
      inputs.self.overlays.additions
      inputs.self.overlays.modifications
      inputs.self.overlays.unstable-packages

      # You can also add overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
    };
  };

  # TODO: Set your username
  home = {
    username = "b2slabs";
    homeDirectory = "/home/b2slabs";
  };

  # Add stuff for your user as you see fit:
  # programs.neovim.enable = true;
  # home.packages = with pkgs; [ steam ];
  home.packages = with pkgs; [
    gh
    # PL
    ## Python
    (python3.withPackages (ps: [
      ps.requests
      ps.matplotlib
    ]))

    ## R
    R
    ## Lisp
    sbcl

    ## C/C++
    cmake
    gcc
    gdb #debugger
    gnumake # make
    libtool

    ## web
    nodejs
    (symlinkJoin {
      name = "burpsuite";
      paths = [ burpsuite ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/burpsuite \
          --set GDK_BACKEND x11 \
          --set GDK_SCALE 2.5 \
          --set GDK_DPI_SCALE 2.5
      '';
    })
    bruno
    hashid # identify hash types

    jq # Terminal Json
    xmlstarlet # Terminal xml

    # LaTeX / pdf
    pkgs.texlive.combined.scheme-full

    # emacs
    gnuplot

    # Images
    inkscape # Image editor
    imagemagick # Image editor
    sxiv # Image viewer

    # Electronics
    unstablePkgs.kicad
    #easyeda2kicad
    saleae-logic-2

    # Hardware
    ltspice
    freecad

    # LLM
    claude-code

    # misc
    jj
    wl-clipboard
    act

    # Apps
    discord
    spotify
    (google-chrome.override {
      # Native Wayland ozone backend segfaults on startup under Hyprland
      # (crashes in GTK4 theme loading); force XWayland instead.
      commandLineArgs = "--ozone-platform=x11";
    })

  ];

  xdg.configFile."mimeapps.list".force = true;
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/pdf" = [ "firefox.desktop" ];
      "text/html" = [ "firefox.desktop" ];
      "x-scheme-handler/http" = [ "firefox.desktop" ];
      "x-scheme-handler/https" = [ "firefox.desktop" ];
      "x-scheme-handler/about" = [ "firefox.desktop" ];
      "x-scheme-handler/unknown" = [ "firefox.desktop" ];
    };
  };

  # Enable home-manager and git
  programs.home-manager.enable = true;
  programs.git.enable = true;

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "26.05";
}
