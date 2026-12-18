{ config, pkgs, ... }:
{
  home.username = "sachi";
  home.homeDirectory = "/home/sachi";

  # Как system.stateVersion: поставь один раз и больше не меняй
  home.stateVersion = "26.11";

  # Пакеты только для тебя (можно постепенно переносить сюда из packages.nix)
  home.packages = with pkgs; [
    cowsay
  ];
}