# Secrets (sops-nix) and the exports that consume them.
{ config, dotfiles, ... }:
{
  sops = {
    defaultSopsFile = ../../secrets/secrets.yaml;
    defaultSopsFormat = "yaml";

    age.keyFile = "${dotfiles.homeDirectory}/.config/sops/age/keys.txt";

    secrets = {
      "figma-api-key" = {
        owner = dotfiles.username;
      };
      # Bearer token for the tailnet-bound zotero-mcp server; the remote
      # assistant needs the same value. See modules/agents/zotero-mcp.nix.
      "zotero-mcp-token" = {
        owner = dotfiles.username;
      };
    };
  };

  programs.fish.interactiveShellInit = ''
    if test -f ${config.sops.secrets.figma-api-key.path}
      set -gx FIGMA_API_KEY (cat ${config.sops.secrets.figma-api-key.path})
    end
  '';
}
