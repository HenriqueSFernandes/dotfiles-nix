# Bootloader, kernel, and the boot splash.
{ pkgs, ... }:

let
  # Elegant GRUB2 theme, trimmed to just the files the theme references.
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

    # Plymouth flicker-free graphical boot splash.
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
}
