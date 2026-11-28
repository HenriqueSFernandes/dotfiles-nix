{ pkgs, dotfiles, ... }:

{
  programs.fish = {
    enable = true;

    shellAliases = {
      ze = "zellij";
      ide = "zellij --layout ide";
      lg = "lazygit";
      ld = "lazydocker";
      nv = "nvim";
      uni = "zellij -l uni";
      # lock = "$HOME/.config/hypr/start-custom-lock.sh";
      oldcat = "cat";
      cat = "bat";
      nix-switch = "sudo nixos-rebuild switch --flake ${dotfiles.path}#${dotfiles.hostname}";
      nix-conf = "cd ${dotfiles.path} && nvim";
      ls = "eza";
      nix-clean = "sudo nix-collect-garbage -d";
      disc = "concord";

    };

    plugins = [
      {
        name = "git-abbr";
        src = pkgs.fetchFromGitHub {
          owner = "lewisacidic";
          repo = "fish-git-abbr";
          rev = "master";
          sha256 = "sha256-6z3Wr2t8CP85xVEp6UCYaM2KC9PX4MDyx19f/wjHkb0=";
        };
      }
    ];

    interactiveShellInit = ''
      bind \e\[1\;5D backward-word
      bind \e\[1\;5C forward-word
      bind \eOc forward-word
      bind \eOd backward-word

      set -g fish_greeting ""

      set -g fish_color_command green --bold

      set -gx PATH /home/ricky/.local/bin $PATH
    '';
  };
}
