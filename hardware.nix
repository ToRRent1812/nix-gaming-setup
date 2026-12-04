{ config, lib, pkgs, ... }:

{
# Sprzęt
  hardware = {
    #xpadneo.enable = true;           # Włącz wsparcie bluetooth do padów xboxowych
    #xone.enable = true;              # Włącz wsparcie xboxowego dongla usb, nie można łączyć z xpadneo
    steam-hardware.enable = true;     # Włącz wsparcie dla kontrolerów steamowych + Valve index

    amdgpu = {
      opencl.enable = true;           # Włącz OpenCL dla AMD GPU
      overdrive.enable = true;        # Pozwól na Overclock potrzebny przez program LACT
    };

    graphics = {
        enable = true;                # Aktywuj akcelerację w aplikacjach 64 bitowych
        enable32Bit = true;           # Aktywuj akcelerację w aplikacjach 32 bitowych
    };

    bluetooth.enable = false;         # Ja nie mam bluetooth, to po co włączać
    uinput.enable = true;             # Włącza tworzenie wirtualnych urządzeń, użyteczne do makro
  };

  services = {
    fstrim.enable = true; # Włącz trim dla SSD
    udisks2 = {           # Dodaj wsparcie podpinania pendrive (LOL)
      enable = true;
      mountOnMedia = true;
    };
  };

  # Aktywuj wirtualizację dla virt managera
  virtualisation = {
    waydroid.enable = false;     # Android na linuxie
    libvirtd.enable = true;
    spiceUSBRedirection.enable = true;
    docker.enable = false;
    podman.enable = false; # Do distrobox
    podman.dockerCompat = false;
  };
}
