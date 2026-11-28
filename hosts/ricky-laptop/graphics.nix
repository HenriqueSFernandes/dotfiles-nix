# GPU drivers. The bus IDs below are specific to this laptop's hybrid setup.
{ config, pkgs, ... }:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;

    powerManagement.enable = false;
    powerManagement.finegrained = false;

    open = false;

    nvidiaSettings = true;

    # temporary fix
    package = config.boot.kernelPackages.nvidiaPackages.stable.overrideAttrs (old: {
      postFixup = (old.postFixup or "") + ''
        patchelf --set-rpath "$out/lib:$libPath" \
          "$bin/lib/xorg/modules/drivers/nvidia_drv.so"
      '';
    });

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      amdgpuBusId = "PCI:6:0:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
