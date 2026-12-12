{ config, pkgs, lib, ... }:
{

  imports = [
    ./dconf.nix
    ./nemoactions/nemoactions.nix
  ];

  programs.gpg.enable = true;

  services.gpg-agent.enable = true;

  home.packages = with pkgs; [
      nemo-fileroller
  ];
}
