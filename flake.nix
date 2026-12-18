{
  description = "NixOS configuration with Flakes";

  inputs = {
    # Стабильный nixpkgs (для большинства пакетов)
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11"; # Укажите вашу версию, например nixos-25.11 или nixos-unstable

    # Нестабильный nixpkgs (для hyprland, kitty, waybar и т.д.)
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    strata.url = "github:lgse/strata";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs"; # использовать твой nixpkgs, а не качать второй
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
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


            # НОВОЕ: подключаем home-manager
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;        # те же пакеты, что и в системе (и allowUnfree тоже)
              home-manager.useUserPackages = true;      # пакеты ставятся в профиль пользователя
              home-manager.backupFileExtension = "backup"; # если файл уже есть, переименует его в .backup, а не упадёт с ошибкой
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.sachi = import ./home.nix;  # конфиг для пользователя sachi
            }
          ];
        };
      };
    };
}
