# Audio con PipeWire + rtkit (prioridad de tiempo real, evita cortes)
{ ... }: {
  flake.nixosModules.desktop-audio = { ... }: {
    security.rtkit.enable = true;
    services.pulseaudio.enable = false;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true; # juegos de 32 bits (Steam/Proton)
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };
}
