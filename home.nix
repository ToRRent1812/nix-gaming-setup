{ config, pkgs, inputs, ... }:
{
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    inputs.zen-browser.homeModules.beta
  ];

  home.username = "rabbit";
  home.homeDirectory = "/home/rabbit";
  home.stateVersion = "25.05";

  # Zmienne środowiskowe użytkownika (przeniesione z configuration.nix)
  home.sessionVariables = {
    EDITOR = "nano";
    OBS_VKCAPTURE = "1";
    OBS_VKCAPTURE_QUIET = "1";
    MESA_SHADER_CACHE_MAX_SIZE = "10G";
  };

  # Konfiguracja zsh
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history.size = 30000;
    shellAliases = {
      nix-switch = "nh os switch /home/rabbit/Dokumenty/Github/my-nix-flake";  # nowa generacja systemu na żywo
      nix-boot = "nh os boot /home/rabbit/Dokumenty/Github/my-nix-flake";      # nowa generacja systemu po restarcie
      nix-ref = "nix flake update --flake /home/rabbit/Dokumenty/Github/my-nix-flake";  # odświeżenie wejść flake'a (flake.lock)
      nix-rep = "nix flake check /home/rabbit/Dokumenty/Github/my-nix-flake";     # sprawdzenie poprawności flake'a
      nix-apps = "nix flake update mpd-player rabbibot --flake /home/rabbit/Dokumenty/Github/my-nix-flake"; # odświeżenie źródeł własnych aplikacji
      nix-up = "tldr --update && flatpak update -y && sudo journalctl --vacuum-time=2d && nix-ref && nix-boot && nh clean all --keep 2"; # aktualizacja systemu po restarcie
      nix-live = "tldr --update && flatpak update -y && sudo journalctl --vacuum-time=2d && nix-ref && nix-switch && nh clean all --keep 2"; # aktualizacja systemu na żywo
      errors = "sudo journalctl --vacuum-time=2d && journalctl -p 3"; # pokaż błędy z dziennika systemowego
      zero = "sudo zerotier-cli";             # skrót do zarządzania ZeroTier
      zero-fix = "sudo route add -host 255.255.255.255 dev ztks575eoa && route -n && sudo zerotier-cli status"; # naprawa server browser LAN w grach
      lowercase = "find . -depth | while read -r f; do mv \"$f\" \"\$(dirname \"$f\")/\$(basename \"$f\" | tr 'A-Z' 'a-z')\"; done";
    };
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "command-not-found" ];
      theme = "fox";
    };
    initContent = ''
      eval "$(${pkgs.coreutils}/bin/dircolors -b)"
    '';
  };

  programs.git = {
    enable = true;
    package = pkgs.gitFull;
    settings.user = {
      name = "Łukasz Zając";
      email = "contact@rbtv.pl";
    };
    lfs.enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "kitty.desktop" ];
  };

  # Wszystkie Flatpaki jako instalacja użytkownika
  services.flatpak = {
    enable = true;
    remotes = [
      {
        name = "flathub";
        location = "https://flathub.org/repo/flathub.flatpakrepo";
      }
      {
        name = "flatpark";
        location = "https://dl.flatpark.org/flatpark.flatpakrepo";
      }
      {
        name = "modmanager-origin";
        location = "https://chrisdkn.github.io/Amethyst-Mod-Manager/repo/";
      }
    ];
    packages = [
      { appId = "ai.storyteller.photocraft"; origin = "flatpark"; }
      { appId = "ai.storyteller.vectorcraft"; origin = "flatpark"; }
      { appId = "io.github.Amethyst.ModManager"; origin = "modmanager-origin"; }

      "ca._0ldsk00l.Nestopia"
      "com.snes9x.Snes9x"
      "com.vysp3r.ProtonPlus"
      "eu.vcmi.VCMI"
      "io.github.hkdb.Aerion"
      "io.github.ihhub.Fheroes2"
      "io.github.marco_calautti.DeltaPatcher"
      "net.pcsx2.PCSX2"
      "net.rpcs3.RPCS3"
      "net.shadps4.shadPS4"
      "org.DolphinEmu.dolphin-emu"
      "org.chromium.Chromium"
      "org.flycast.Flycast"
      "org.ppsspp.PPSSPP"
    ];
    update.auto.enable = true;
    uninstallUnmanaged = true;  # Usuwa inne flatpaki których tu nie ma
  };

  # Zen Browser z modułu home-manager
  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
    languagePacks = ["en-GB" "pl"];
  };
}
