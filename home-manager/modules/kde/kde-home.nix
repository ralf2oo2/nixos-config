{pkgs, ...}: {

  home.packages = with pkgs; [
    qogir-kde
    papirus-icon-theme
    openzone-cursors
    roboto
  ];

  programs.plasma = {
    enable = true;
    overrideConfig = true;

    workspace = {
      lookAndFeel = "com.github.vinceliuice.Qogir-dark";
      colorScheme = "QogirDark";
      theme = "Qogir-dark";
      iconTheme = "Papirus-Dark";
      cursor = {
        theme = "OpenZone_Fire_Slim";
        size = 24;
      };
    };

    panels = [
      {
        location = "bottom";
        height = 36;
        screen = "all";
        widgets = [
          "org.kde.plasma.kickoff"
          "org.kde.plasma.icontasks"
          "org.kde.plasma.marginsseparator"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
        ];
      }
    ];

    fonts = {
      general = {
        family = "Roboto";
        pointSize = 9;
      };
      toolbar = {
        family = "Roboto";
        pointSize = 9;
      };
      menu = {
        family = "Roboto";
        pointSize = 9;
      };
      windowTitle = {
        family = "Roboto";
        pointSize = 9;
      };
      small = {
        family = "Roboto";
        pointSize = 8;
      };
      fixedWidth = {
        family = "monospace";
        pointSize = 10;
      };
    };
  };
}