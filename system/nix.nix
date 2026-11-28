# Nix daemon settings, overlays, and package-policy flags.
{ inputs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    max-jobs = 4;
  };

  programs.nix-ld.enable = true;

  nixpkgs.overlays = [
    (final: prev: {
      zotero = inputs.nixpkgs-zotero.legacyPackages.${prev.system}.zotero;
    })
    # TEMPORARY: workaround for NixOS/nixpkgs#578265 (posthog broken with mcp 2).
    # Remove once the fix lands in the locked nixos-unstable revision.
    (import ../overlays/posthog-unbreak.nix)
  ];
}
