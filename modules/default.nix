{ config
, inputs
, dotfiles
, ...
}:

{
  imports = [
    ./agents
    ./apps
    ./browsers
    ./desktop
    ./editors
    ./shell
    ./terminals
    ./theme
    ./tools
    ../pkgs
  ];

  dconf.settings = {
    "org/freedesktop/ibus/general/hotkey" = {
      triggers = [ ];
    };
  };

  home = {
    username = dotfiles.username;
    homeDirectory = dotfiles.homeDirectory;

    stateVersion = "25.11";
    pointerCursor.enable = true;

    file = {
      # Vendored third-party agent skills. Kept at this path because the agent
      # harness discovers it there; symlinked out of the store so it can be
      # edited without a rebuild.
      ".agents/skills".source =
        config.lib.file.mkOutOfStoreSymlink "${dotfiles.path}/.agents/skills";
    };

    sessionVariables = {
      DIRENV_LOG_FORMAT = "";
      XDG_CURRENT_DESKTOP = "Hyprland";
      KUBECONFIG = "$HOME/.kube/config";
      XDG_SESSION_TYPE = "wayland";
      XDG_SESSION_DESKTOP = "Hyprland";
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };

  programs.home-manager.enable = true;

  services.awww.enable = true;
}
