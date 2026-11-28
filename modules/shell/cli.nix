# CLI tools and the packages they need.
{ pkgs, dotfiles, ... }:
{
  home.packages = with pkgs; [
    manix
    networkmanagerapplet
    nodejs_24
    pamixer
    playerctl
  ];

  programs = {

    gh.enable = true;

    nh = {
      enable = true;
      flake = dotfiles.path;
    };

    git = {
      enable = true;
      settings = {
        user = {
          name = "HenriqueSFernandes";
          email = "henriquesardofernandes@gmail.com";
        };
        init.defaultBranch = "main";
        push.autoSetupRemote = true;
        credential.helper = "store";
      };
    };

    bat = {
      enable = true;
      config = {
        style = "grid,header";
      };
    };
    eza = {
      enable = true;
      enableFishIntegration = true;
      icons = "always";
      colors = "always";
      git = true;
    };

    fzf = {
      enable = true;
      enableFishIntegration = true;
      defaultCommand = "fd --hidden --strip-cwd-prefix --exclude .git";
    };

    fd = {
      enable = true;
    };

    zoxide = {
      enable = true;
      enableFishIntegration = true;
      options = [
        "--cmd cd"
      ];
    };

    direnv = {
      enable = true;
      enableFishIntegration = true;
      nix-direnv.enable = true;
      silent = true;
    };

    ripgrep.enable = true;

  };

}
