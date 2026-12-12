{inputs, ...}: {
  imports = [
    inputs.mango.nixosModules.mango
    inputs.noctalia.nixosModules.default
  ];
  programs.mango.enable = true;

    programs.noctalia = {
      enable = true;

      systemd.enable = true;

    # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
      recommendedServices.enable = true;
  } ;
}