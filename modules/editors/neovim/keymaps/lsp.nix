# LSP actions.
{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>h";
      action = "<cmd>InlayHints<cr>";
      options.desc = "Toggle LSP inlay hints";
    }
    {
      mode = "n";
      key = "<M-F>";
      action = "<cmd>lua require('conform').format({ lsp_fallback = true, async = false, timeout_ms = 500 })<cr>";
      options = {
        desc = "Format buffer";
        silent = true;
      };
    }
  ];
}
