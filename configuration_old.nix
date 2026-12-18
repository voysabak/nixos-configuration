# # Edit this configuration file to define what should be installed on
# # your system. Help is available in the configuration.nix(5) man page, on
# # https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# { config, pkgs, ... }:
# let
#   helium-browser = pkgs.appimageTools.wrapType2 {
#     pname = "helium-browser";
#     version = "latest";
#     src = pkgs.fetchurl {
#       url = "https://github.com/imputnet/helium-linux/releases/download/0.16.5.1/helium-0.16.5.1-x86_64.AppImage"; # укажите прямую ссылку на нужный release AppImage
#       sha256 = "1v2xn70lxfn1y5wmp77dinfc4q2dm7svy2d118dzpf9s1v1b1brp"; # укажите актуальный sha256
#     };
#   };
# in
# {

#   imports = [
#     # Include the results of the hardware scan.
#     ./hardware-configuration.nix
#   ];

#   # Use the systemd-boot EFI boot loader.
#   boot.loader.systemd-boot.enable = true;
#   boot.loader.efi.canTouchEfiVariables = true;

#   # Use latest kernel.
#   boot.kernelPackages = pkgs.linuxPackages_7_1;

#   networking.hostName = "nixos"; # Define your hostname.
#   #networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
#   # Configure network proxy if necessary
#   # networking.proxy.default = "http://user:password@proxy:port/";
#   # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

#   # Enable networking
#   networking.networkmanager.enable = true;

#   # Set your time zone.
#   time.timeZone = "Asia/Tashkent";

#   # Select internationalisation properties.
#   i18n.defaultLocale = "en_US.UTF-8";

#   # Configure keymap in X11
#   services.xserver.xkb = {
#     layout = "us";
#     variant = "";
#   };

#   # Define a user account. Don't forget to set a password with ‘passwd’.
#   users.users."sachi" = {
#     isNormalUser = true;
#     description = "sachi";
#     extraGroups = [
#       "networkmanager"
#       "wheel"
#     ];
#     packages = with pkgs; [ ];
#   };

#   # Allow unfree packages
#   nixpkgs.config.allowUnfree = true;

#   # List packages installed in system profile.
#   # You can use https://search.nixos.org/ to find more packages (and options).
#   # environment.systemPackages = with pkgs; [
#   #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
#   #   wget
#   # ];

#   # Some programs need SUID wrappers, can be configured further or are
#   # started in user sessions.
#   # programs.mtr.enable = true;
#   # programs.gnupg.agent = {
#   #   enable = true;
#   #   enableSSHSupport = true;
#   # };

#   # List services that you want to enable:

#   # Enable the OpenSSH daemon.
#   # services.openssh.enable = true;

#   # Open ports in the firewall.
#   # networking.firewall.allowedTCPPorts = [ ... ];
#   # networking.firewall.allowedUDPPorts = [ ... ];
#   # Or disable the firewall altogether.
#   # networking.firewall.enable = false;

#   # Copy the NixOS configuration file and link it from the resulting system
#   # (/run/current-system/configuration.nix). This is useful in case you
#   # accidentally delete configuration.nix.
#   # system.copySystemConfiguration = true;

#   # This option defines the first version of NixOS you have installed on this particular machine,
#   # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
#   #
#   # Most users should NEVER change this value after the initial install, for any reason,
#   # even if you've upgraded your system to a new NixOS release.
#   #
#   # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
#   # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
#   # to actually do that.
#   #
#   # This value being lower than the current NixOS release does NOT mean your system is
#   # out of date, out of support, or vulnerable.
#   #
#   # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
#   # and migrated your data accordingly.
#   #
#   # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
#   system.stateVersion = "26.05"; # Did you read the comment?

#   #NVIDIA
#   hardware.graphics = {
#     enable = true;
#     enable32Bit = true;
#   };
#   services.xserver.videoDrivers = [ "nvidia" ];

#   hardware.nvidia = {
#     modesetting.enable = true;

#     powerManagement.enable = false;
#     powerManagement.finegrained = false;

#     open = true;
#     nvidiaSettings = true;

#     package = config.boot.kernelPackages.nvidiaPackages.stable;

#   };
#   environment.sessionVariables = {
#     LIBVA_DRIVER_NAME = "nvidia";
#     XDG_SESSION_TYPE = "wayland";
#     GBM_BACKEND = "nvidia-drm";
#     __GLX_VENDOR_LIBRARY_NAME = "nvidia";
#     NIXOS_OZONE_WL = "1";
#   };

#   #Hyprland
#   programs.hyprland = {
#     enable = true;
#     withUWSM = true;
#     xwayland.enable = true;
#   };
#   xdg.portal = {
#     enable = true;
#     extraPortals = [
#       pkgs.xdg-desktop-portal-hyprland
#       pkgs.xdg-desktop-portal-gtk
#     ];
#   };

#   security.rtkit.enable = true;
#   services.pipewire = {
#     enable = true;
#     alsa.enable = true;
#     alsa.support32Bit = true;
#     pulse.enable = true;
#   };
#   environment.systemPackages = with pkgs; [
#     kitty
#     waybar
#     rofi
#     wl-clipboard
#     git
#     nautilus
#     firefox
#     dosfstools
#     exfatprogs
#     ntfs3g
#     fish
#     fastfetch
#     wlogout
#     yazi
#     telegram-desktop
#     obsidian
#     vscode
#     btop
#     spotify
#     bitwarden-desktop
#     cliphist
#     hyprshot
#     ddcutil
#     openrgb
#     hyprpolkitagent
#     nwg-look
#     pavucontrol
#     hyprlock
#     hyprpaper
#     swayimg
#     steam
#     vlc
#     neovim
#     libsForQt5.qtstyleplugin-kvantum
#     libsForQt5.qt5ct
#     swaynotificationcenter
#     file-roller
#     unzip
#     helium-browser
#     chafa
#     vesktop
#     nixfmt
#   ];

#   fonts.packages = with pkgs; [
#     nerd-fonts.jetbrains-mono
#     roboto-mono
#     rubik
#   ];

#   fonts.fontconfig = {
#     enable = true;
#     defaultFonts = {
#       monospace = [ "Roboto Mono" ];
#       sansSerif = [ "Roboto Mono" ]; # Если хотите вообще весь интерфейс сделать моноширинным
#     };
#   };

#   # For mounted devices
#   services.udisks2.enable = true;
#   services.gvfs.enable = true;
#   boot.supportedFilesystems = [
#     "ntfs"
#     "exfat"
#     "vfat"
#   ];

#   #OpenRgb
#   services.hardware.openrgb.enable = true;

#   # catppuccin = {
#   #  enable = true;
#   # flavor = "mocha"; # latte, frappe, macchiato, mocha
#   #accent = "mauve";
#   #};
#   #nix.settings.experimental-features = [ "nix-command" "flakes" ];

#   programs.fish = {
#     enable = true;
#     shellAliases = {
#       nos = "sudo nixos-rebuild switch";
#       nob = "sudo nixos-rebuild build";

#       c = "clear";
#       ll = "ls -la";

#       sachi_bit = "echo 'j2ix%}j>>+=5QLc' | wl-copy";
#     };
#   };
# }
