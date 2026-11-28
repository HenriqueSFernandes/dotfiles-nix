# The shell: interactive shell, prompt, and CLI tools.
{ ... }:
{
  imports = [
    ./cli.nix
    ./fish.nix
    ./starship.nix
  ];
}
