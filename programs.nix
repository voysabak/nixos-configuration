{ config, pkgs, ... }:
{
  services.hardware.openrgb.enable = true;

  programs.fish = {
    enable = true;
    shellAliases = {
#       nos = "sudo nixos-rebuild switch";
#       nob = "sudo nixos-rebuild build";
#
#       nof = "cd /etc/nixos/ & sudo nixos-rebuild switch --flake .#nixos";
#       upd = "sudo nix-channel --update";
#       fupd = "cd /etc/nixos/ & nix flake update";
      nos = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nob = "sudo nixos-rebuild build --flake /etc/nixos#nixos";
      fupd = "nix flake update --flake /etc/nixos";
      c = "clear";
      ll = "ls -la";

      sachi_bit = "echo 'your_command_or_phrase' | wl-copy";
      

      ai_run = "ollama run llama3.1";

      ff = "fastfetch";

      split_lock_off = "sudo sysctl -w kernel.split_lock_mitigate=0";
      split_lock_on = "sudo sysctl -w kernel.split_lock_mitigate=1";
    };
    interactiveShellInit = ''
      if test -z "$WAYLAND_DISPLAY" -a -z "$DISPLAY" -a (tty) = "/dev/tty1"
        exec start-hyprland
      end
    '';
  };

  programs.gamemode = {
    enable = true;
    enableRenice = true; # Приоритет CPU для игр
    settings = {
      general = {
        softrealtime = "auto";
        renice = 10;
      };
    };
  };

  hardware.steam-hardware.enable = true;
  programs.steam = {
    enable = true;
    extest.enable = false;
  };
  programs.gamescope.enable = true;

  programs.dconf.enable = true;

  # services.ollama = {
  #   enable = false;
  #   # Выберите ускорение под вашу видеокарту:
  #   package = pkgs.ollama-cuda;

  #   # Опционально: загружать нужные модели автоматически при старте службы
  #   loadModels = [ "llama3.1" ];
  # };

  # services.open-webui = {
  #   enable = false;
  #   port = 8080;
  #   environment = {
  #     OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
  #   };
  # };

  networking.firewall = {
    enable = true;
  };

  # Enable Bluetooth support
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false; # Powers up the Bluetooth module on boot
    settings = {
      General = {
        Experimental = true; # Shows battery charge percentages in applets
      };
    };
  };

  # Enable Blueman manager applet service (optional but recommended)
  services.blueman.enable = true;

  services.printing = {
    enable = true;
    # Драйверы для принтеров Canon и других мар
    drivers = [
      pkgs.gutenprint
      pkgs.cnijfilter2
    ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ]; # Поддержка современных сетевых/USB сканеров
  };

  users.users.sachi.extraGroups = [
    "scanner"
    "lp"
    # for docker  docker compose up -d
    "docker"
  ];

  environment.systemPackages = with pkgs; [
    (wrapOBS {
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-pipewire-audio-capture
        obs-vaapi
        obs-vkcapture
      ];
    })
  ];


  # DOCKER
  # Включаем демон Docker
  virtualisation.docker.enable = true;

  # Добавляем вашего пользователя в группу docker,
  # чтобы можно было запускать docker без sudo (потребуется перелогин)

  # Опционально: если планируете пробрасывать порт 3000, откройте его в фаерволе
  # networking.firewall.allowedTCPPorts = [ 3000 ];


  #VirtualBOX
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "sachi" ];



  # FLATPAK
  services.flatpak.enable = true;

  #SSH
  services.openssh = {
    enable = true;
  };

  #KDE CONNECT
  programs.kdeconnect.enable = true;
}
