# Who the user is.
{ dotfiles, ... }:
{
  home = {
    username = dotfiles.username;
    homeDirectory = dotfiles.homeDirectory;
    stateVersion = "25.11";
  };
}
