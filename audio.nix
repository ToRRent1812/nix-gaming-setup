{ config, lib, pkgs, ... }:

{
  security.rtkit.enable = true;

  # NixOS daje limity RealTtime tylko grupie @pipewire, a zwykły użytkownik
  # nie jest jej członkiem. Bez tego EasyEffects działa bez RT i dzieje się pierdzenie/crackling.
  security.pam.loginLimits = [
    { domain = "rabbit"; item = "rtprio";  type = "-"; value = "95"; }
    { domain = "rabbit"; item = "nice";    type = "-"; value = "-19"; }
    { domain = "rabbit"; item = "memlock"; type = "-"; value = "4194304"; }
  ];

  services.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    extraConfig.pipewire."92-audio-latency" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.allowed-rates" = [ 48000 ];

        # Tylko potęgi dwójki. Jak laguje, spróbuj 1024
        "default.clock.quantum" = 512;
        "default.clock.min-quantum" = 512;
        "default.clock.max-quantum" = 512;
      };
    };
  };
}
