# Session-wide environment and desktop integration toggles.
{ ... }:
{
  home.pointerCursor.enable = true;

  home.sessionVariables = {
    DIRENV_LOG_FORMAT = "";
    XDG_CURRENT_DESKTOP = "Hyprland";
    KUBECONFIG = "$HOME/.kube/config";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # IBus swallows Super+Space, which the Hyprland launcher needs.
  dconf.settings = {
    "org/freedesktop/ibus/general/hotkey" = {
      triggers = [ ];
    };
  };
}
