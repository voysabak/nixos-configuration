{ config, pkgs, inputs, ... }:
let
  helium-browser = pkgs.appimageTools.wrapType2 {
    pname = "helium-browser";
    version = "latest";
    src = pkgs.fetchurl {
      url = "https://github.com/imputnet/helium-linux/releases/download/0.23.1.1/helium-0.23.1.1-x86_64.AppImage"; # укажите прямую ссылку на нужный release AppImage
      sha256 = "c278b105f170841402546022cd4c135d7cb17ec6df2e12bda2570771fc0cb0b6"; # укажите актуальный sha256 nix-prefetch-url https://ссылка-на-файл/Helium.AppImage
    };
  };
#  unstable =
#    import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz")
#      {
#        config = {
#          allowUnfree = true;
#        };
#      };

  unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true; # Разрешаем несвободное ПО (для discord, spotify и т.д.)
  };
#   strataSrc = builtins.fetchGit {
#     url = "https://github.com/lgse/strata.git";
#     rev = "2d2a14610c5d68eb9f77384e4f1414c0489cd232"; 
#   };
# 
#   strata = pkgs.callPackage "${strataSrc}/package.nix" {
#     # Переопределяем rustPlatform, используя unstable
#     rustPlatform = unstable.makeRustPlatform {
#       rustc = unstable.rustc;
#       cargo = unstable.cargo;
#     };
#   };
in
{
  environment.systemPackages = with pkgs; [
    # unstable.hyprland
    unstable.kitty
    dconf
    unstable.waybar
    rofi
    wl-clipboard
    git
    #nautilus
    unstable.firefox
    dosfstools
    exfatprogs
    ntfs3g
    fish
    fastfetch
    wlogout
    unstable.yazi
    unstable.telegram-desktop
    unstable.obsidian
    unstable.vscode
    btop
    spotify
    unstable.bitwarden-desktop
    cliphist
    hyprshot
    ddcutil
    openrgb
    hyprpolkitagent
    nwg-look
    pavucontrol
    hyprlock
    hyprpaper
    swayimg
    steam
    vlc
    neovim
    libsForQt5.qtstyleplugin-kvantum
    libsForQt5.qt5ct
    unstable.swaynotificationcenter
    file-roller
    unzip
    chafa
    # vesktop
    nodejs
    unstable.discord
    nixfmt
    gamescope
    gamemode
    mangohud
    baobab
    catppuccin-cursors.macchiatoDark
    glib
    gsettings-desktop-schemas
    # ollama
    # open-webui
    ludusavi
    foliate
    blueman
    cups
    cups-filters
    system-config-printer
    #losslesscut-bin
    #shotcut
    #super-productivity
    sassc
    gnome-themes-extra
    catppuccin-gtk
    helium-browser
    dua
    libnotify
    unstable.protonplus
    dbeaver-bin
    unstable.bruno
    unstable.opencode
    lsof
    unstable.zed-editor
    sound-theme-freedesktop
    gh
    qbittorrent
    claude-code
  ];

#   # STRATA CONFIGS
#   xdg.portal.enable = true;
#   xdg.portal.extraPortals = [ strata.fileChooserPortal ];
#   # Указываем Strata в качестве бэкенда для FileChooser
#   xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [ "strata" ];
# 
#   # Добавляем DBus сервис FileManager1 от Strata
#   services.dbus.packages = [ strata.fileManagerService ];

  # Включаем gvfs для поддержки сетевых ресурсов и udisks2 для управления дисками
  # services.gvfs.enable = true;
  # services.udisks2.enable = true;


  

}