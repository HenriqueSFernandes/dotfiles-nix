# GUI applications that need nothing more than "install + enable".
{ ... }:
{
  imports = [
    ./communication.nix
    ./sync.nix
  ];
}
