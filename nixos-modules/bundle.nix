{ pkgs, ... }: {
  imports = [
    ./bootloader.nix
    ./user.nix
    #./xfce.nix
    ./sound.nix
    ./bluetooth.nix
    #./xfconf.nix
    ./git.nix
    ./nvidia.nix
    # ./cinnamon.nix
    ./kde/kde.nix
    ./steam.nix
    ./java.nix
    ./filesystem.nix
    #./pinta.nix
    ./appimage.nix
    ./wine.nix
    # ./hyprland.nix
    ./discord.nix
    ./unpackaged/bundle.nix
    # ./wayfire.nix
    ./wacom.nix
    ./background/background.nix
    ./reversing/reversing.nix
    ./terminal-programming/terminal-programming.nix
    # ./mangowc.nix
    ./unpackaged/bundle.nix
    ./sddm.nix
  ];

  environment.systemPackages = [
    (pkgs.callPackage ./manatan.nix { })
  ];
}
