{ config, pkgs, inputs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) system;

  # pi installs its npm extension packages at runtime into the agent directory.
  # Some of them pull native addons that ship prebuilds for darwin/win32 only
  # (@plannotator/pi-extension -> @plannotator/webtui -> node-pty), so on Linux
  # npm falls back to `node-gyp rebuild`, which needs python3, a C++ compiler
  # and make on PATH. Expose those to pi (and the npm it spawns) only, instead
  # of adding a compiler to the whole session.
  piPackage = inputs.pi.packages.${system}.coding-agent;
in
{
  programs.pi.coding-agent = {
    enable = true;
    package = pkgs.symlinkJoin {
      name = "pi-coding-agent-with-native-build-tools";
      paths = [ piPackage ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/pi \
          --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.python3 pkgs.gcc pkgs.gnumake ]}
      '';
      meta = piPackage.meta // {
        mainProgram = "pi";
      };
    };
    rules = ./rules.md;
    settings = {
      # theme = "catppuccin-mocha";
      defaultProvider = "opencode-go";
      defaultModel = "kimi-k2.7-code";
      defaultThinkingLevel = "high";
      hideThinkingBlock = true;
      packages = [
        "npm:pi-mcp-adapter"
        "npm:pi-web-access"
        "npm:@juicesharp/rpiv-ask-user-question"
        "npm:pi-lens"
        "npm:pi-nvim"
        "npm:@juicesharp/rpiv-todo"
        "npm:@plannotator/pi-extension"
        "npm:pi-powerline-footer"
        "npm:@narumitw/pi-btw"
        "npm:@narumitw/pi-usage"
        "git:github.com/otahontas/pi-coding-agent-catppuccin"
      ];
    };
  };

  # Theme comes from the "git:github.com/otahontas/pi-coding-agent-catppuccin"
  # package above; no local theme file needed.

  # Global shared MCP config (~/.config/mcp/mcp.json, read by pi-mcp-adapter
  # in every project). Secret-free stdio servers only: the ArtCraft apps
  # installed in pkgs/gui.nix, driven headlessly via their *-cli binaries.
  # Servers that need credentials (freecad/kino/figma) stay in the runtime
  # ~/.pi/agent/mcp.json, which the adapter merges after this file.
  home.file.".config/mcp/mcp.json".source = ./mcp.json;
}
