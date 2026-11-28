# Bluetooth and the Logitech trackball.
{ ... }:
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };

  hardware.logitech.wireless = {
    enable = true;
  };

  programs.solaar.enable = true;
}
