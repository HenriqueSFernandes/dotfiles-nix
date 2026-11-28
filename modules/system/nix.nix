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
      zotero = inputs.nixpkgs-zotero.legacyPackages.${prev.stdenv.hostPlatform.system}.zotero;
    })
  ] ++ import ../../overlays;
}
