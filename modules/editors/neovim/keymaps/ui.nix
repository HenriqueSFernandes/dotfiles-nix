# Panels, previews, and display toggles.
{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = [ "n" ];
      key = "<leader>m";
      action = ":PeekOpen<cr>";
      options.desc = "Open markdown preview";
    }
    {
      mode = [ "n" ];
      key = "<leader>o";
      action = "<cmd>AerialToggle right<cr>";
      options.desc = "Toggle Outline";
    }
    {
      mode = "n";
      key = "<leader>n";
      action = "<cmd>nohls<cr>";
      options.desc = "Hide search results";
    }
  ];
}
