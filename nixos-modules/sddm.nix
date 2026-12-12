{ inputs, ... }: {
  services.displayManager = {
    sddm.enable = true;
  };

  imports = [inputs.silentSDDM.nixosModules.default];

  programs = {
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    silentSDDM = {
      enable = true;
      theme = "default";
    };
  };
}