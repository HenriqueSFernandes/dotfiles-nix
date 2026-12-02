# Single source of truth for values that were previously copy-pasted across
# modules: user identity, dotfiles path, and the theme (flavor + accent).
#
# Consumed by every module as the `dotfiles` argument (see flake.nix).
# Never hardcode "/home/ricky", "mocha" or "blue" in a module again.
let
  username = "ricky";
  homeDirectory = "/home/${username}";

  # Machine
  hostname = "ricky-laptop";

  # Tailnet address of this machine (tailscale ip -4). Used as the bind
  # address for services that are meant to be reachable from other tailnet
  # nodes only, rather than from whatever LAN the laptop is on.
  tailscaleIPv4 = "100.94.75.85";

  # Theme
  flavor = "mocha";
  accent = "blue";
  font = "FiraCode Nerd Font";
in
{
  inherit username homeDirectory hostname flavor accent font tailscaleIPv4;

  # Absolute path to this repo (what Home Manager symlinks point at).
  path = "${homeDirectory}/dotfiles";

  # `catppuccin.<prog>` stanzas are all "enable + flavor"; this keeps
  # modules/theme/catppuccin.nix to one line per program.
  catppuccinFor = _program: {
    enable = true;
    inherit flavor;
  };
}
