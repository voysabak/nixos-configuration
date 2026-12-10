{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages;

  networking.hostName = "nixos";

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Tashkent";

  i18n.defaultLocale = "en_US.UTF-8";

  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users."sachi" = {
    isNormalUser = true;
    description = "sachi";
    extraGroups = [
      "networkmanager"
      "wheel"
      "gamemode"
      "video"
      "render"
    ];
    shell = pkgs.fish;
  };
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";

  services.udisks2.enable = true;
  services.gvfs.enable = true;
  boot.supportedFilesystems = [
    "ntfs"
    "exfat"
    "vfat"
  ];

  nix.settings = {
    # Автоматически объединять одинаковые файлы в /nix/store (сохраняет место на диске)
    auto-optimise-store = true;
  };

  nix.gc = {
    # Включаем автоматический сборщик мусора
    automatic = true;

    # Запускать каждую неделю (по воскресеньям)
    dates = "weekly";

    # Удалять генерации старше 7 дней (можно указать 14d, 30d и т.д.)
    options = "--delete-older-than 7d";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
}
