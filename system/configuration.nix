{ pkgs, config, inputs, ... }:

let
  elegantTheme = pkgs.stdenv.mkDerivation {
    name = "elegant-grub2-forest-window-right-dark";
    src = pkgs.fetchFromGitHub {
      owner = "vinceliuice";
      repo = "Elegant-grub2-themes";
      rev = "92cdac334cf7bc5c1d68c2fbb266164653b4b502";
      hash = "sha256-fbZLWHxnLBrqBrS2MnM2G08HgEM2dmZvitiCERie0Cc=";
    };
    installPhase = ''
      mkdir -p $out
      cp common/terminus-*.pf2 $out/
      cp common/unifont-16.pf2 $out/
      cp backgrounds/backgrounds-forest/background-forest-window-right-dark.jpg $out/background.jpg
      cp config/theme-window-right-dark-1080p.txt $out/theme.txt
      cp assets/assets-other/other-1080p/select_e-forest-dark.png $out/select_e.png
      cp assets/assets-other/other-1080p/select_c-forest-dark.png $out/select_c.png
      cp assets/assets-other/other-1080p/select_w-forest-dark.png $out/select_w.png
      cp assets/assets-other/other-1080p/window-right-alt.png $out/info.png
      cp assets/assets-other/other-1080p/Default.png $out/logo.png
      cp -r assets/assets-icons-dark/icons-dark-1080p $out/icons
    '';
  };
in
{
  imports = [ ];

  nixpkgs.overlays = [
    (final: prev: {
      zotero = inputs.nixpkgs-zotero.legacyPackages.${prev.system}.zotero;
    })
    # TEMPORARY: workaround for NixOS/nixpkgs#578265 (posthog broken with mcp 2).
    # Remove once the fix lands in the locked nixos-unstable revision.
    (import ../overlays/posthog-unbreak.nix)
  ];

  sops = {
    defaultSopsFile = ../secrets/secrets.yaml;
    defaultSopsFormat = "yaml";

    age.keyFile = "/home/ricky/.config/sops/age/keys.txt";

    secrets = {
      "figma-api-key" = {
        owner = "ricky";
      };
    };
  };

  programs.nix-ld.enable = true;

  programs.dconf.enable = true;

  programs.solaar.enable = true;

  programs.fish.interactiveShellInit = ''
    if test -f ${config.sops.secrets.figma-api-key.path}
      set -gx FIGMA_API_KEY (cat ${config.sops.secrets.figma-api-key.path})
    end
  '';

  boot = {
    loader = {
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = true;
      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        configurationLimit = 5;
        useOSProber = true;
        theme = elegantTheme;
      };
    };
    supportedFilesystems = [ "ntfs" ];
    kernelModules = [ "nf_tables" "nf_nat" "nf_nat_ipv4" "iptable_nat" "iptable_filter" ];
    kernel.sysctl = {
      "net.bridge.bridge-nf-call-iptables" = 0;
      "net.bridge.bridge-nf-call-ip6tables" = 0;
      "net.bridge.bridge-nf-call-arptables" = 0;
    };

    # Plymouth flicker-free graphical boot splash
    plymouth = {
      enable = true;
      theme = "deus_ex";
      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "deus_ex" ];
        })
      ];
    };

    # Load the AMD iGPU driver in initrd so Plymouth can start early.
    initrd.kernelModules = [ "amdgpu" ];

  };

  services.udisks2.enable = true;

  services.flatpak.enable = true;

  services.logind.settings = {
    Login = {
      HandlePowerKey = "ignore";
    };
  };

  hardware.logitech.wireless = {
    enable = true;
  };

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

  networking.hostName = "ricky-laptop";
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };
  networking.nameservers = [ "1.1.1.1" "1.0.0.1" ];

  virtualisation = {
    docker = {
      enable = true;
      daemon.settings = {
        insecure-registries = [ "172.28.255.200" ];
      };
    };
  };
  users.extraGroups.vboxusers.members = [ "ricky" ];

  time.timeZone = "Europe/Lisbon";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_PT.UTF-8";
    LC_IDENTIFICATION = "pt_PT.UTF-8";
    LC_MEASUREMENT = "pt_PT.UTF-8";
    LC_MONETARY = "pt_PT.UTF-8";
    LC_NAME = "pt_PT.UTF-8";
    LC_NUMERIC = "pt_PT.UTF-8";
    LC_PAPER = "pt_PT.UTF-8";
    LC_TELEPHONE = "pt_PT.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.xserver.enable = true;
  services.resolved.enable = true;

  services.xserver.xkb = {
    layout = "us";
    options = "caps:escape";
  };

  services.displayManager.gdm.enable = false;
  services.desktopManager.gnome.enable = true;

  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    autoNumlock = true;
  };

  programs.silentSDDM = {
    enable = true;
    theme = "catppuccin-mocha";
  };

  services.tailscale.enable = true;

  services.printing.enable = true;


  services.udev.packages = [
    pkgs.platformio-core.udev
    pkgs.openocd 
  ];

  services.udev.extraRules = ''
    SUBSYSTEM=="powercap", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chmod a+r /sys/class/powercap/%k/energy_uj"
    SUBSYSTEM=="powercap", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chmod a+r /sys/class/powercap/%k/max_energy_range_uj"
  '';

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.ricky = {
    isNormalUser = true;
    shell = pkgs.fish;
    description = "ricky";
    extraGroups = [ "networkmanager" "wheel" "docker" "vboxusers" "dialout" ];
  };

  programs.hyprland.enable = true;

  programs.steam.enable = true;

  programs.fish.enable = true;

  services = {
    gvfs.enable = true;
    tumbler.enable = true;
  };
  programs.xfconf.enable = true;
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-volman
      thunar-vcs-plugin
      thunar-shares-plugin
      thunar-archive-plugin
      thunar-media-tags-plugin
    ];
  };

  nixpkgs.config.allowUnfree = true;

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

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    max-jobs = 4;
  };
  fonts.packages = [ pkgs.nerd-fonts.fira-code ];

  fonts.fontconfig.enable = true;
  environment.systemPackages = with pkgs; [
    kdePackages.qtdeclarative
    kdePackages.qtsvg
    kdePackages.qtmultimedia
    ntfs3g
  ];
  system.stateVersion = "25.11";
}

