{
  description = "NixOS configuration with Flakes";

  inputs = {
    # Стабильный nixpkgs (для большинства пакетов)
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # Нестабильный nixpkgs (для hyprland, kitty, waybar и т.д.)
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      ...
    }@inputs:
    {
      nixosConfigurations = {
        # ВАЖНО: Замените "your-hostname" на имя вашего компьютера (команда hostname)
        nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          # Передаём inputs в модули, чтобы использовать их в configuration.nix
          specialArgs = { inherit inputs; };

          modules = [
            # Подключаем ваш старый configuration.nix
            ./configuration.nix
          ];
        };
      };
    };
}
