# Paths inside this repo that must stay editable without a rebuild.
{ config, dotfiles, ... }:
{
  home.file = {
    # Vendored third-party agent skills. Kept at this path because the agent
    # harness discovers it there; symlinked out of the store so it can be
    # edited without a rebuild.
    ".agents/skills".source =
      config.lib.file.mkOutOfStoreSymlink "${dotfiles.path}/.agents/skills";
  };
}
