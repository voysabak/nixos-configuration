{ inputs, pkgs, ... }:
let
  strata = inputs.strata.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  environment.systemPackages = [ strata ];
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ strata.fileChooserPortal ];
  xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [ "strata" "gtk" ];
  services.dbus.packages = [ strata.fileManagerService ];

  # Включаем gvfs для поддержки сетевых ресурсов и udisks2 для управления дисками
  services.gvfs.enable = true;
  services.udisks2.enable = true;
}