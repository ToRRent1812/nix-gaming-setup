{ config, lib, pkgs, inputs, pkgs-unstable, ... }:
{
  imports =
    [ # Inne configi do zaimportowania
      ./hardware-configuration.nix
      ./services.nix
      ./vr.nix
      ./programs.nix
      ./boot.nix
      ./hardware.nix
      ./audio.nix
      ./locale.nix
      ./network.nix
    ];

  nixpkgs.config = {
    allowUnfree = true;         # Programy nie-wolnościowe (steam, discord, itp)
    permittedInsecurePackages = [
      "sidequest-1.4.1"   # 26.11 oznacza sidequest jako insecure
    ];
  };

  # Automatyczne czyszczenie staroci
  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = [ "nix-command" "flakes" ]; #Aktywacja flakeów
    };
  };

  security.sudo.wheelNeedsPassword = false; # Użytkownicy w grupie wheel nie muszą pisać hasła do sudo

  # Konto użytkownika. Zmień rabbit na własny nick podany w instalacji. Zmień rabbit również w pliku services.nix, zakładka Displaymanager
  users.users.rabbit = {
    isNormalUser = true;
    description = "rabbit";
    extraGroups = [ "networkmanager" "wheel" "docker" "users" ];
  };

  users.defaultUserShell = pkgs.zsh;   # Ustaw zsh domyślnie dla wszystkich
  users.groups.libvirtd.members = ["rabbit"]; # Dodaj mnie do wirtualizacji
  services.flatpak.enable = true; # Globalne wsparcie Flatpak
  fonts.fontDir.enable = true;

  # Aktywuj portale XDG
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    config.common = {
      default = [ "kde" ];
      "org.freedesktop.impl.portal.Settings" = [ "kde" ];
    };
  };

  # Wbudowane w nixos moduły programów i ich opcje. Programy użytkowe są w programs.nix
  programs = {

    cdemu = {  # Włącz wsparcie płyt i ich montowania
      enable = true;
      gui = true;
      group = "wheel";
    };

    nix-ld.enable = true; # Pozwala ładować statyczne bibloteki. Użyteczne jak ściągasz gotowe linuxowe gry i programy.
    nh.enable = true; #Rozszerzenie komend nixos

    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
      extraPkgs = pkgs: with pkgs; [ # Dodatkowe paczki systemowe które mogą wymagać pliki .appimage
          icu
        ];
      };
    };

    java.enable = true;               # Włącz wsparcie java
    npm.enable = true;                # Włącz wsparcie npm dla Hugo
    virt-manager.enable = true;       # Dodaj virt manager
    dconf.enable = true;              # Włącz dconf by działały niektóre programy gnome
    kde-pim.enable = false;           # Usuń kalendarz, kmail i inne gówno KDE
    zsh.enable = true;                # Systemowy zsh
  };

  # Wersja na której zainstalowałeś nixos.
  # By dokonać dużej aktualizacji, wpisz w terminal.
  # sudo nix-channel --add https://channels.nixos.org/nixos-26.05 nixos
  # 26.05 zastąp nową wersją
  # Zmiana stateVersion poniżej spowoduje że config może być niekompatybilny i będzie wymagać manualnej interwencji.
  # Nie musisz zmieniać stateVersion by zaktualizować Nixos!
  # Jeżeli będziesz po latach instalować NixOS z tym configiem, to pamiętaj by zmienić stateVersion zgodnie z wersją iso której użyłeś
  system.stateVersion = "25.05";
}
