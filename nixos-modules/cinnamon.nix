{ pkgs, inputs, ... }:
{
  services = {
    desktopManager = {
      cinnamon.enable = true;
    };
  };

  services.displayManager = {
    defaultSession = "cinnamon";
  };

  services.libinput.enable = true;

  environment.systemPackages = with pkgs; [
    pkgs.file-roller
    #ulauncher
  ];
}