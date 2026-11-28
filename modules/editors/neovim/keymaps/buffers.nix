# Buffer and file navigation.
{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = [ "n" "v" ];
      key = "<Tab>";
      action = "<cmd>BufferLineCycleNext<cr>";
      options.desc = "Next Buffer";
    }
    {
      mode = [ "n" "v" ];
      key = "<S-Tab>";
      action = "<cmd>BufferLineCyclePrev<cr>";
      options.desc = "Previous Buffer";
    }
    {
      mode = [ "n" "v" ];
      key = "<leader>w";
      action = "<cmd>bd<cr>";
      options.desc = "Close Buffer";
    }
    {
      mode = "n";
      key = "<leader>e";
      action = ":Neotree filesystem reveal left toggle<CR>";
      options.desc = "Toggle file explorer";
    }
  ];
}
